#!/usr/bin/env ruby
# frozen_string_literal: true

# History check for every repo with agent commits (instruction-file history only for repos
# that have no instruction file today).
#
#   A. Did an instruction file ever exist (AGENTS.md, CLAUDE.md, Cursor/Copilot/Gemini files)
#      and get deleted or renamed? Full history of the default branch is searched per path.
#   B. What do the agent commits in these repos touch? Dependency manifests, Docker/CI files,
#      or dependency-related wording in the commit message.
#
# Needs results/repos.csv from collect_dependency_data.rb (run that first).
#
# Usage (from the php_agentic_dataset folder):
#   set GITHUB_TOKEN=...
#   ruby analysis/history_check.rb --limit 2          # quick trial
#   ruby analysis/history_check.rb
#
# Outputs (in results/):
#   history_instruction_files.csv   instruction-file paths with any past commits, per repo
#   history_agent_commits.csv       one row per agent commit read (message, files, dependency flags)
#   history_summary.txt             counts
#
# Heuristics only (file names and keywords). Spot-check before reporting numbers.

require_relative 'collect_dependency_data'

INSTR_PATHS = %w[AGENTS.md CLAUDE.md GEMINI.md .cursorrules .windsurfrules .github/copilot-instructions.md
                 .claude/CLAUDE.md .cursor/rules .claude .github/instructions].freeze
DEP_MSG = /depend|bump|upgrad|composer|npm|yarn|pnpm|renovate|dependabot|lock ?file|vulnerab|\bcve\b/i
PACKAGE_MANAGERS = %w[composer npm yarn pnpm bun pip bundler go cargo maven/gradle].freeze

def read_repos(results_dir)
  CSV.read(File.join(results_dir, 'repos.csv'), headers: true, encoding: 'bom|utf-8').select do |r|
    r['latest100_agent_commits'].to_i.positive?
  end
end

def history_of(gh, repo, branch, max_pages)
  all = []
  max_pages.times do |i|
    params = { sha: branch, per_page: 100 }
    params[:page] = i + 1 if i.positive?
    page = gh.get("/repos/#{repo}/commits", **params) || []
    all.concat(page)
    break if page.size < 100
  end
  all
end

def main
  opts = { results: File.expand_path('../results', __dir__), max_pages: 3, max_detail: 60 }
  OptionParser.new do |o|
    o.on('--results DIR') { |v| opts[:results] = v }
    o.on('--max-pages N', Integer, 'pages of 100 commits scanned for agent commits (default 3)') { |v| opts[:max_pages] = v }
    o.on('--max-detail N', Integer, 'max agent commits read in detail per repo (default 60)') { |v| opts[:max_detail] = v }
    o.on('--limit N', Integer) { |v| opts[:limit] = v }
  end.parse!

  gh = GitHub.new(File.join(opts[:results], '.cache'))
  abort 'No GitHub token found. Set GITHUB_TOKEN or run `gh auth login`.' if gh.token.to_s.empty?
  collector = Collector.new(gh, '2000-01-01', 10)

  repos = read_repos(opts[:results])
  repos = repos.first(opts[:limit]) if opts[:limit]
  warn "#{repos.size} repos with agent commits"

  instr_rows = []
  commit_rows = []
  scanned = {}
  repos.each_with_index do |r, i|
    repo = r['repo']
    branch = r['default_branch']
    warn "[#{i + 1}/#{repos.size}] #{repo}"

    # A. instruction files that existed in the past (only for repos with none today)
    (r['n_instruction_files'].to_i.zero? ? INSTR_PATHS : []).each do |p|
      cs = gh.get("/repos/#{repo}/commits", sha: branch, path: p, per_page: 100) || []
      next if cs.empty?

      instr_rows << { 'repo' => repo, 'path' => p, 'commits_touching' => cs.size,
                      'first_commit_date' => cs.last['commit']['committer']['date'][0, 10],
                      'last_commit_date' => cs.first['commit']['committer']['date'][0, 10],
                      'first_sha' => cs.last['sha'][0, 7], 'last_sha' => cs.first['sha'][0, 7],
                      'url' => cs.first['html_url'] }
    end

    # B. agent commits in recent history (up to max_pages * 100 commits)
    history = history_of(gh, repo, branch, opts[:max_pages])
    scanned[repo] = history.size
    agent = history.select { |c| collector.agent_commit?(c) }
    agent.first(opts[:max_detail]).each do |c|
      detail = gh.get("/repos/#{repo}/commits/#{c['sha']}") || {}
      files = (detail['files'] || []).map { |f| f['filename'] }
      managers = files.filter_map { |f| manager_of(f) }.uniq
      pm = managers & PACKAGE_MANAGERS
      msg = c['commit']['message'].lines.first.to_s.strip
      commit_rows << { 'repo' => repo, 'has_instruction_file' => r['n_instruction_files'].to_i.positive?, 'sha' => c['sha'][0, 7], 'date' => c['commit']['committer']['date'][0, 10],
                       'message' => msg[0, 120], 'files_changed' => files.size,
                       'touches_package_manifest' => !pm.empty?, 'package_managers' => pm.sort.join(';'),
                       'touches_docker_or_ci' => !(managers & %w[docker github-actions]).empty?,
                       'message_mentions_dependencies' => msg.match?(DEP_MSG), 'url' => c['html_url'] }
    end
  end

  write_csv(File.join(opts[:results], 'history_instruction_files.csv'), instr_rows)
  write_csv(File.join(opts[:results], 'history_agent_commits.csv'), commit_rows)

  with_instr = instr_rows.map { |r| r['repo'] }.uniq
  by_repo = commit_rows.group_by { |r| r['repo'] }
  dep_repos = by_repo.count { |_, rs| rs.any? { |r| r['touches_package_manifest'] } }
  mgr = Hash.new(0)
  commit_rows.each { |r| r['package_managers'].split(';').each { |m| mgr[m] += 1 } }
  pct = ->(k, n) { n.zero? ? '0%' : "#{(k * 100.0 / n).round}%" }
  n = commit_rows.size
  lines = [
    "Repos checked (agent commits in the latest 100): #{repos.size}",
    "Commits scanned per repo: up to #{opts[:max_pages] * 100} (median #{scanned.values.sort[scanned.size / 2]})", '',
    'A. Instruction files in the past',
    "  repos where an instruction-file path has past commits: #{with_instr.size}",
    "  paths found: #{instr_rows.group_by { |r| r['path'] }.map { |p, rs| "#{p}: #{rs.size}" }.join(', ')}", '',
    'B. Agent commits in these repos',
    "  agent commits read: #{n} across #{by_repo.size} repos",
    "  touching a package manifest or lockfile: #{commit_rows.count { |r| r['touches_package_manifest'] }} (#{pct.call(commit_rows.count { |r| r['touches_package_manifest'] }, n)})",
    "  touching Docker or CI files: #{commit_rows.count { |r| r['touches_docker_or_ci'] }} (#{pct.call(commit_rows.count { |r| r['touches_docker_or_ci'] }, n)})",
    "  message mentions dependencies (keywords): #{commit_rows.count { |r| r['message_mentions_dependencies'] }} (#{pct.call(commit_rows.count { |r| r['message_mentions_dependencies'] }, n)})",
    "  repos with at least one agent commit on a package manifest: #{dep_repos} of #{by_repo.size}",
    "  manifest commits by manager: #{mgr.sort_by { |_, v| -v }.map { |k, v| "#{k}: #{v}" }.join(', ')}"
  ]
  File.write(File.join(opts[:results], 'history_summary.txt'), "#{lines.join("\n")}\n", encoding: 'UTF-8')
  puts lines
end

main if $PROGRAM_NAME == __FILE__
