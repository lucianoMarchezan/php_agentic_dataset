#!/usr/bin/env ruby
# frozen_string_literal: true

# Collect the data for the 19 Nov 2026 meeting questions from the php_agentic_dataset repos.
#
# Questions covered (per repo, then summarised):
#   Q1  What does the default agent instruction file say about dependency management?   (Alireza)
#   Q2  How many package managers does each project use, incl. Docker?                   (Madjda)
#   Q3  Do agents keep dependencies up to date, for each package manager?                (Yogya)
#   Q4  Did agents handle PHP2Shell? (PHP runtime declared + agent commits touching
#       PHP-related files after the cut-off date)
#
# Lives in <repo>/analysis/ and writes to <repo>/results/ by default.
# Usage (from the php_agentic_dataset folder):
#   set GITHUB_TOKEN=...                                  # or log in with `gh auth login`
#   ruby analysis/collect_dependency_data.rb --limit 5             # quick trial run
#   ruby analysis/collect_dependency_data.rb                       # all repos in README.md
#   ruby analysis/collect_dependency_data.rb --since 2026-10-22    # date for the agent-commit queries
#   ruby analysis/collect_dependency_data.rb --repos owner/a,owner/b
#
# Outputs (in --out, default <repo>/results):
#   repos.csv                     one row per repo (Q2, Q3, Q4 flags and counts)
#   instruction_files.csv         one row per agent instruction file (Q1)
#   default_agent_file_lines.csv  dependency-related lines of each repo's default agent file (Q1)
#   agent_commits.csv             agent-authored commits touching dependency/PHP files (Q3, Q4)
#   summary.txt                   counts answering each question
# Responses are cached in <out>/.cache, so an interrupted run resumes without repeating calls.
# Needs a GitHub token (roughly 15-25 API calls per repo). Standard library only.
#
# Everything here is a heuristic over file names, file text and commit metadata.
# Spot-check before reporting numbers.

require 'csv'
require 'digest'
require 'fileutils'
require 'json'
require 'net/http'
require 'open3'
require 'optparse'
require 'time'
require 'uri'

# Agent detection, copied from parse.rb so the numbers match how the dataset was built.
AGENT_LOGINS = /\A(?:copilot|copilot-swe-agent|claude|claude-code|openai-codex|codex|devin-ai|cursoragent|cursor-agent)(?:\[bot\])?\z/i
AGENT_EMAILS = /\A(?:noreply@anthropic\.com|codex@openai\.com|(?:\d+\+)?(?:copilot(?:-swe-agent)?|claude(?:-code)?|openai-codex|codex|devin-ai|cursoragent|cursor-agent)(?:\[bot\])?@users\.noreply\.github\.com)\z/i
COAUTHOR = /^Co-authored-by:[^\r\n]*<([^<>\r\n]+)>[ \t]*\r?$/i

# Instruction files and dependency vocabulary
INSTR_NAMES = %w[agents.md claude.md skill.md skills.md gemini.md copilot-instructions.md
                 .cursorrules cursor.mdc .windsurfrules].freeze
INSTR_EXTRA = %r{(^|/)\.cursor/rules/.+\.mdc?\z}i
# Strict: lines that are really about managing dependencies
DEP_TERMS = ['dependenc', 'lockfile', 'lock file', 'composer.lock', 'package.json', 'renovate', 'dependabot',
             'outdated', 'semver', 'supply chain', 'update package', 'bump', 'version constraint',
             'composer update', 'composer require', 'npm update', 'npm audit', 'npm install', 'yarn add',
             'pnpm add', 'pip install', 'requirements.txt'].freeze
DEP_RE = Regexp.new(DEP_TERMS.map { |t| Regexp.escape(t) }.join('|'), Regexp::IGNORECASE)
# Loose: any package-manager command or vendor dir (mostly setup/test how-tos, not dependency policy)
CMD_RE = %r{\b(composer|npm|yarn|pnpm|pip3?|bundle)\b|vendor/}i

RENOVATE_RE = %r{(^|/)(renovate\.json5?|\.renovaterc(\.json5?)?|\.github/renovate\.json5?|\.gitlab/renovate\.json5?)\z}i
DEPENDABOT_RE = %r{\A\.github/dependabot\.ya?ml\z}i
PHP_FILES_RE = %r{(^|/)(composer\.(json|lock)|\.php-version|\.tool-versions)\z|dockerfile|compose.*\.ya?ml\z|\A\.github/workflows/}i

# Package manager implied by a file path (nil if none).
def manager_of(path)
  p = path.downcase
  b = File.basename(p)
  return 'composer' if %w[composer.json composer.lock].include?(b)
  return 'npm' if %w[package.json package-lock.json npm-shrinkwrap.json].include?(b)
  return 'yarn' if b == 'yarn.lock'
  return 'pnpm' if b == 'pnpm-lock.yaml'
  return 'bun' if %w[bun.lockb bun.lock].include?(b)
  return 'pip' if b.match?(/\Arequirements.*\.txt\z/) || %w[pyproject.toml pipfile pipfile.lock poetry.lock setup.py].include?(b)
  return 'bundler' if %w[gemfile gemfile.lock].include?(b)
  return 'go' if %w[go.mod go.sum].include?(b)
  return 'cargo' if %w[cargo.toml cargo.lock].include?(b)
  return 'maven/gradle' if %w[pom.xml build.gradle build.gradle.kts].include?(b)
  return 'docker' if b.start_with?('dockerfile') || b.end_with?('.dockerfile') || b.match?(/\A(docker-)?compose.*\.ya?ml\z/)
  return 'github-actions' if p.start_with?('.github/workflows/') && b.match?(/\.ya?ml\z/)

  nil
end

# Minimal GitHub API client with an on-disk cache and rate-limit handling.
class GitHub
  attr_reader :token

  def initialize(cache_dir)
    @token = ENV['GITHUB_TOKEN'] || ENV['GH_TOKEN']
    @token = gh_cli_token if @token.to_s.empty?
    @cache = cache_dir
    FileUtils.mkdir_p(@cache)
  end

  # GET /endpoint. raw: true returns file text; otherwise parsed JSON. nil for 404/409/451.
  def get(endpoint, raw: false, **params)
    url = "https://api.github.com#{endpoint}"
    url += "?#{URI.encode_www_form(params)}" unless params.empty?
    key = File.join(@cache, "#{Digest::SHA1.hexdigest("#{url}|#{raw}")}.json")
    return JSON.parse(File.read(key, encoding: 'UTF-8'))['v'] if File.exist?(key)

    body = fetch(url, raw ? 'application/vnd.github.raw+json' : 'application/vnd.github+json')
    value = raw || body.nil? ? body : JSON.parse(body)
    File.write(key, JSON.generate('v' => value), encoding: 'UTF-8')
    value
  end

  private

  def gh_cli_token
    out, status = Open3.capture2('gh', 'auth', 'token')
    status.success? ? out.strip : nil
  rescue StandardError
    nil
  end

  def fetch(url, accept)
    uri = URI(url)
    headers = { 'Accept' => accept, 'User-Agent' => 'php-agentic-dataset', 'X-GitHub-Api-Version' => '2022-11-28' }
    headers['Authorization'] = "Bearer #{@token}" unless @token.to_s.empty?
    4.times do |attempt|
      response = begin
        Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 15, read_timeout: 60) { |h| h.get(uri.request_uri, headers) }
      rescue Net::OpenTimeout, Net::ReadTimeout, SocketError, Errno::ECONNRESET
        sleep(2**attempt)
        next
      end
      code = response.code.to_i
      return response.body.to_s.dup.force_encoding('UTF-8').scrub if code == 200
      return nil if [404, 409, 451].include?(code)

      if [403, 429].include?(code) && response['x-ratelimit-remaining'] == '0'
        wait = [5, response['x-ratelimit-reset'].to_i - Time.now.to_i + 2].max
        warn "  rate limit reached, sleeping #{wait}s"
        sleep([wait, 3700].min)
        next
      end
      if code >= 500 && attempt < 3
        sleep(2**attempt)
        next
      end
      raise "GitHub API #{code} for #{url}: #{response.body.to_s[0, 200]}"
    end
    raise "network failure for #{url}"
  end
end

class Collector
  def initialize(gh, since, max_instr)
    @gh = gh
    @since = since
    @max_instr = max_instr
  end

  def agent_commit?(commit)
    %w[author committer].any? do |role|
      AGENT_LOGINS.match?(commit.dig(role, 'login').to_s) ||
        AGENT_EMAILS.match?(commit.dig('commit', role, 'email').to_s)
    end || commit.fetch('commit').fetch('message').scan(COAUTHOR).any? { |(email)| AGENT_EMAILS.match?(email) }
  end

  def raw(repo, path, ref)
    @gh.get("/repos/#{repo}/contents/#{path.split('/').map { |s| URI.encode_www_form_component(s).gsub('+', '%20') }.join('/')}",
            raw: true, ref: ref).to_s
  end

  # PHP runtime declared in composer.json, .php-version and Dockerfiles: [[source, value], ...]
  def php_runtime(repo, sha, paths)
    found = []
    if paths.include?('composer.json')
      begin
        j = JSON.parse(raw(repo, 'composer.json', sha))
        found << ['composer require.php', j.dig('require', 'php')] if j.dig('require', 'php')
        found << ['composer config.platform.php', j.dig('config', 'platform', 'php')] if j.dig('config', 'platform', 'php')
      rescue JSON::ParserError, TypeError
        nil
      end
    end
    if paths.include?('.php-version')
      v = raw(repo, '.php-version', sha).strip
      found << ['.php-version', v.lines.first.to_s.strip] unless v.empty?
    end
    paths.select { |p| File.basename(p).downcase.start_with?('dockerfile') }.first(3).each do |p|
      m = raw(repo, p, sha).match(/^\s*FROM\s+\S*php[:\-]?(\d+(?:\.\d+)*)/i)
      found << [p, "php #{m[1]}"] if m
    end
    found
  end

  # Package managers invoked inside Dockerfiles (in addition to 'docker' itself)
  def docker_managers(repo, sha, paths)
    patterns = { 'composer' => /\bcomposer\b/i, 'npm' => /\bnpm\b/i, 'yarn' => /\byarn\b/i, 'pnpm' => /\bpnpm\b/i,
                 'pip' => /\bpip3?\b/i, 'apt' => /\bapt(-get)?\b/i, 'apk' => /\bapk\s+add\b/i, 'bundler' => /\bbundle\b/i }
    found = []
    paths.select { |p| File.basename(p).downcase.start_with?('dockerfile') }.first(5).each do |p|
      txt = raw(repo, p, sha)
      found |= patterns.select { |_, rx| txt.match?(rx) }.keys
    end
    found
  end

  def collect(repo)
    info = @gh.get("/repos/#{repo}")
    return nil unless info

    branch = info['default_branch']
    commits = @gh.get("/repos/#{repo}/commits", sha: branch, per_page: 100) || []
    return nil if commits.empty?

    head = commits.first['sha']
    tree = @gh.get("/repos/#{repo}/git/trees/#{head}", recursive: 1) || { 'tree' => [], 'truncated' => false }
    paths = tree['tree'].select { |e| e['type'] == 'blob' }.map { |e| e['path'] }
    row = { 'repo' => repo, 'default_branch' => branch, 'head_sha' => head[0, 7], 'tree_truncated' => tree['truncated'] }

    # Q2: package managers
    mgr_files = Hash.new { |h, k| h[k] = [] }
    paths.each { |p| (m = manager_of(p)) && mgr_files[m] << p }
    dock = mgr_files.key?('docker') ? docker_managers(repo, head, paths) : []
    # docker and github-actions are tooling, not package managers; managers run *inside* Dockerfiles are counted via dock
    declared = mgr_files.keys - %w[github-actions docker]
    row['package_managers'] = declared.sort.join(';')
    row['n_package_managers'] = declared.size
    row['docker_invoked_managers'] = dock.sort.join(';')
    row['n_managers_incl_docker_cmds'] = (declared | dock).size
    row['has_docker'] = mgr_files.key?('docker')
    row['has_github_actions'] = mgr_files.key?('github-actions')

    # Q3: update automation
    renovate = paths.select { |p| RENOVATE_RE.match?(p) }
    dependabot = paths.select { |p| DEPENDABOT_RE.match?(p) }
    ecosystems = dependabot.empty? ? [] : raw(repo, dependabot.first, head).scan(/package-ecosystem:\s*["']?([\w-]+)/).flatten.uniq.sort
    row['renovate'] = !renovate.empty?
    row['dependabot'] = !dependabot.empty?
    row['dependabot_ecosystems'] = ecosystems.join(';')

    # Q4: PHP runtime
    rt = php_runtime(repo, head, paths)
    row['php_runtime_declared'] = !rt.empty?
    row['php_runtime'] = rt.map { |s, v| "#{s}: #{v}" }.join('; ')

    # Q1: instruction files (default = root AGENTS.md, else root CLAUDE.md, else shallowest)
    instr = paths.select { |p| INSTR_NAMES.include?(File.basename(p).downcase) || INSTR_EXTRA.match?(p) }
    instr.sort_by! { |p| [{ 'agents.md' => 0, 'claude.md' => 1 }.fetch(p.downcase, 2), p.count('/'), p] }
    row['n_instruction_files'] = instr.size
    row['default_agent_file'] = instr.first.to_s
    row['instr_mentions_dependencies'] = false
    row['instr_mentions_pkg_commands'] = false
    instr_rows = []
    default_lines = []
    instr.first(@max_instr).each_with_index do |p, i|
      txt = raw(repo, p, head)
      lines = txt.lines.each_with_index.select { |l, _| DEP_RE.match?(l) }.map { |l, n| [n + 1, l.strip] }
      terms = txt.scan(DEP_RE).map(&:downcase).uniq.sort
      instr_rows << { 'repo' => repo, 'file' => p, 'is_default' => i.zero?, 'bytes' => txt.bytesize,
                      'mentions_dependency_mgmt' => !lines.empty?, 'n_matching_lines' => lines.size,
                      'mentions_pkg_commands' => txt.match?(CMD_RE),
                      'matched_terms' => terms.join(';'),
                      'example_lines' => lines.first(3).map { |_, l| l[0, 160] }.join(' || ') }
      row['instr_mentions_dependencies'] = true unless lines.empty?
      row['instr_mentions_pkg_commands'] ||= txt.match?(CMD_RE)
      default_lines = lines.map { |n, l| { 'repo' => repo, 'file' => p, 'line_no' => n, 'text' => l[0, 300] } } if i.zero?
    end
    row['default_file_mentions_dependencies'] = !default_lines.empty?

    # Q3/Q4: agent-authored commits touching dependency / PHP files since the cut-off
    targets = {}
    mgr_files.each { |m, files| files.min_by(3) { |f| [f.count('/'), f] }.each { |f| targets[f] = m } }
    agent_rows = []
    targets.each do |f, m|
      (@gh.get("/repos/#{repo}/commits", sha: branch, path: f, since: "#{@since}T00:00:00Z", per_page: 100) || []).each do |c|
        next unless agent_commit?(c)

        agent_rows << { 'repo' => repo, 'sha' => c['sha'][0, 7], 'date' => c['commit']['committer']['date'][0, 10],
                        'manager' => m, 'path' => f, 'php_related' => PHP_FILES_RE.match?(f),
                        'message' => c['commit']['message'].lines.first.to_s.strip[0, 120], 'url' => c['html_url'] }
      end
    end
    php_agent = agent_rows.select { |r| r['php_related'] }
    row['agent_commits_on_dep_files'] = agent_rows.map { |r| r['sha'] }.uniq.size
    row['agent_managers'] = agent_rows.map { |r| r['manager'] }.uniq.sort.join(';')
    composer_agent = agent_rows.select { |r| r['manager'] == 'composer' }
    row['agent_composer_commits'] = composer_agent.map { |r| r['sha'] }.uniq.size
    row['agent_composer_commit_dates'] = composer_agent.map { |r| r['date'] }.uniq.sort.join(';')
    row['agent_php_related_commits'] = php_agent.map { |r| r['sha'] }.uniq.size
    row['agent_php_commit_dates'] = php_agent.map { |r| r['date'] }.uniq.sort.join(';')
    row['latest100_agent_commits'] = commits.count { |c| agent_commit?(c) }
    [row, instr_rows, default_lines, agent_rows]
  end
end

def read_repos_from_readme(path)
  File.readlines(path, encoding: 'UTF-8').filter_map { |line| line[/\A\|\s*\d+\s*\|\s*\[([^\]]+)\]\(/, 1] }
end

def write_csv(path, rows)
  File.open(path, 'w:UTF-8') do |f|
    f.write("﻿") # BOM so Excel opens it as UTF-8
    next if rows.empty?

    f.write(CSV.generate_line(rows.first.keys))
    rows.each { |r| f.write(CSV.generate_line(r.values)) }
  end
end

def summarise(repos, out)
  n = repos.size
  c = ->(k) { repos.count { |r| r[k] && r[k] != 0 } }
  php = repos.select { |r| r['php_runtime_declared'] }
  mgr = Hash.new(0)
  amgr = Hash.new(0)
  repos.each do |r|
    r['package_managers'].split(';').each { |m| mgr[m] += 1 }
    r['agent_managers'].split(';').each { |m| amgr[m] += 1 }
  end
  dist = repos.group_by { |r| r['n_package_managers'] }.transform_values(&:size).sort
  dist_docker = repos.group_by { |r| r['n_managers_incl_docker_cmds'] }.transform_values(&:size).sort
  fmt = ->(h) { h.sort_by { |_, v| -v }.map { |k, v| "#{k}: #{v}" }.join(', ') }
  lines = [
    "Repos analysed: #{n}", '',
    'Q1 (Alireza)  Instruction files',
    "  repos with >=1 instruction file: #{c.call('n_instruction_files')}",
    "  repos where ANY instruction file mention dependency-management terms (strict): #{c.call('instr_mentions_dependencies')}",
    "  repos where the DEFAULT agent file mentions them: #{c.call('default_file_mentions_dependencies')}",
    "  repos whose instruction files mention package-manager commands (loose): #{c.call('instr_mentions_pkg_commands')}",
    '  see default_agent_file_lines.csv for what it says', '',
    'Q2 (Madjda)  Package managers (excluding docker and github-actions as tools)',
    "  repos with Docker files: #{c.call('has_docker')}",
    "  distribution of #managers per repo (manifest files): #{dist.map { |k, v| "#{k}: #{v}" }.join(', ')}",
    "  distribution incl. managers run inside Dockerfiles (apt, apk, composer, npm...): #{dist_docker.map { |k, v| "#{k}: #{v}" }.join(', ')}",
    "  repos where Dockerfiles run a package manager: #{repos.count { |r| !r['docker_invoked_managers'].empty? }}",
    "  repos per manager: #{fmt.call(mgr)}", '',
    'Q3 (Yogya)  Keeping dependencies up to date',
    "  Renovate: #{c.call('renovate')}   Dependabot: #{c.call('dependabot')}",
    "  repos with an agent-authored commit on a dependency/manifest file since the cut-off: #{c.call('agent_commits_on_dep_files')}",
    "  ...by package manager (repos): #{amgr.empty? ? 'none' : fmt.call(amgr)}", '',
    'Q4  PHP2Shell',
    "  repos declaring a PHP runtime (meeting notes: 36): #{php.size}",
    "  repos with an agent-authored commit on composer.json/composer.lock since the cut-off: #{repos.count { |r| r['agent_composer_commits'].positive? }}",
    "  of those declaring a PHP runtime, with an agent-authored commit on PHP-related files (composer/Docker/CI/.php-version): #{php.count { |r| r['agent_php_related_commits'].positive? }}",
    '  note: meeting notes list 7 commits; compare with agent_commits.csv (php_related = true)'
  ]
  File.write(File.join(out, 'summary.txt'), "#{lines.join("\n")}\n", encoding: 'UTF-8')
  puts lines
end

def main
  opts = { readme: File.expand_path('../README.md', __dir__), out: File.expand_path('../results', __dir__), since: '2026-10-22', max_instr: 10 }
  OptionParser.new do |o|
    o.banner = 'Usage: ruby analysis/collect_dependency_data.rb [options]'
    o.on('--readme PATH', 'dataset README with the ranking table') { |v| opts[:readme] = v }
    o.on('--repos LIST', Array, 'comma-separated owner/name list instead of the README') { |v| opts[:repos] = v }
    o.on('--out DIR', 'output folder (default <repo>/results)') { |v| opts[:out] = v }
    o.on('--since DATE', 'only look at commits from this date, YYYY-MM-DD (default 2026-10-22)') { |v| opts[:since] = v }
    o.on('--limit N', Integer, 'only the first N repos') { |v| opts[:limit] = v }
    o.on('--max-instr N', Integer, 'max instruction files read per repo (default 10)') { |v| opts[:max_instr] = v }
  end.parse!

  FileUtils.mkdir_p(opts[:out])
  gh = GitHub.new(File.join(opts[:out], '.cache'))
  abort 'No GitHub token found. Set GITHUB_TOKEN or run `gh auth login` (unauthenticated use is capped at 60 requests/hour).' if gh.token.to_s.empty?

  repos = opts[:repos] || read_repos_from_readme(opts[:readme])
  repos = repos.first(opts[:limit]) if opts[:limit]
  collector = Collector.new(gh, opts[:since], opts[:max_instr])
  rows = []
  instr = []
  default_lines = []
  commits = []
  failed = []
  repos.each_with_index do |repo, i|
    warn "[#{i + 1}/#{repos.size}] #{repo}"
    begin
      res = collector.collect(repo)
    rescue StandardError => e
      warn "  FAILED: #{e.message}"
      failed << [repo, e.message]
      next
    end
    if res.nil?
      failed << [repo, 'no default branch / no commits']
      next
    end
    rows << res[0]
    instr.concat(res[1])
    default_lines.concat(res[2])
    commits.concat(res[3])
  end
  write_csv(File.join(opts[:out], 'repos.csv'), rows)
  write_csv(File.join(opts[:out], 'instruction_files.csv'), instr)
  write_csv(File.join(opts[:out], 'default_agent_file_lines.csv'), default_lines)
  write_csv(File.join(opts[:out], 'agent_commits.csv'), commits)
  summarise(rows, opts[:out])
  warn "\nFailed repos:\n#{failed.map { |r, e| "  #{r}: #{e}" }.join("\n")}" unless failed.empty?
end

main if $PROGRAM_NAME == __FILE__
