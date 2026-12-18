#!/usr/bin/env python3
"""Split the repos whose instruction files mention dependencies into 4 review groups.

Reads results/repos.csv, results/instruction_files.csv and README.md (selection evidence).
Writes analysis/review_groups.md. Groups are balanced (sizes differ by at most 1) and
stratified by project kind, using a fixed seed so the split is reproducible.
Usage (from the repo root): python analysis/split_for_review.py
"""
import random
import re
from pathlib import Path
from urllib.parse import quote

import pandas as pd

ROOT = Path(__file__).resolve().parent.parent
SEED, N_GROUPS = 2026, 4

repos = pd.read_csv(ROOT / "results/repos.csv", encoding="utf-8-sig").fillna("")
files = pd.read_csv(ROOT / "results/instruction_files.csv", encoding="utf-8-sig").fillna("")

# Selection evidence = last column of the README ranking table
evidence = {}
for line in (ROOT / "README.md").read_text(encoding="utf-8").splitlines():
    m = re.match(r"\|\s*\d+\s*\|\s*\[([^\]]+)\]\(", line)
    if m:
        evidence[m.group(1)] = line.rstrip().rstrip("|").rsplit("| ", 1)[-1].strip()

def evidence_text(s):
    m = re.match(r"\[(.+?)\]\((.+)\)$", s)
    return f"[{m.group(1)}]({m.group(2)})" if m else s

def kind(r):
    inst, acted = r.n_instruction_files > 0, r.latest100_agent_commits > 0
    return {(True, True): "Instruction file and agent commits",
            (True, False): "Instruction file, no agent commits"}.get((inst, acted), "Other")

sel = repos[repos.instr_mentions_dependencies.astype(str) == "True"].copy()
sel["kind"] = sel.apply(kind, axis=1)

# Stratified balanced split: shuffle within kind, deal round-robin, continuing the rotation
rng = random.Random(SEED)
groups = {i: [] for i in range(N_GROUPS)}
slot = 0
for k in sorted(sel.kind.unique()):
    names = sorted(sel[sel.kind == k].repo)
    rng.shuffle(names)
    for n in names:
        groups[slot % N_GROUPS].append(n)
        slot += 1
by_repo = sel.set_index("repo")

def blob_url(repo, sha, path):
    return f"https://github.com/{repo}/blob/{sha}/" + "/".join(quote(p) for p in path.split("/"))

out = [
    "# Manual review groups: instruction files that mention dependencies",
    "",
    f"{len(sel)} of {len(repos)} repositories have at least one instruction file that matches the dependency "
    f"keyword list (`DEP_TERMS` in `collect_dependency_data.rb`, which includes the general term `dependenc`). "
    f"They are split into {N_GROUPS} groups for four reviewers: sizes {', '.join(str(len(g)) for g in groups.values())}, "
    "stratified by project kind, random with a fixed seed (`analysis/split_for_review.py`).",
    "",
    "**How to read an entry**",
    "- *Selected because*: the agent evidence that put the repo in the dataset (from `README.md`).",
    "- *Instruction files*: only files whose text matched a dependency keyword. The link points to the file at the "
    "commit that was analysed. *Matched terms* and *example lines* are what the keyword search found, so check them in context.",
    "- Keyword matching is loose. A match may be about something else (for example \"dependency injection\").",
    "",
]
for gi in range(N_GROUPS):
    out += [f"## Group {gi + 1} ({len(groups[gi])} repositories)", ""]
    for repo in sorted(groups[gi], key=str.lower):
        r = by_repo.loc[repo]
        out += [f"### {repo}", "",
                f"- Repository: https://github.com/{repo}",
                f"- Selected because: {evidence_text(evidence.get(repo, 'n/a'))}",
                f"- Project kind: {r.kind} ({int(r.latest100_agent_commits)} agent commits in the latest 100)",
                f"- Instruction files in repo: {int(r.n_instruction_files)}"
                + (" (only the first 10 were read)" if r.n_instruction_files > 10 else ""),
                f"- Default agent file: `{r.default_agent_file}`", "- Instruction files that mention dependencies:"]
        fm = files[(files.repo == repo) & (files.mentions_dependency_mgmt.astype(str) == "True")]
        for _, f in fm.sort_values(["is_default", "n_matching_lines"], ascending=False).iterrows():
            ex = f.example_lines.split(" || ")[0].replace("|", "\\|")[:160]
            out += [f"  - [{f.file}]({blob_url(repo, r.head_sha, f.file)})"
                    + (" (default)" if str(f.is_default) == "True" else ""),
                    f"    - Matched terms: {f.matched_terms.replace(';', ', ')} ({int(f.n_matching_lines)} matching lines)",
                    f"    - Example line: {ex}"]
        out.append("")
(ROOT / "analysis/review_groups.md").write_text("\n".join(out) + "\n", encoding="utf-8")
print("groups:", [len(g) for g in groups.values()], "missing evidence:", [n for g in groups.values() for n in g if n not in evidence])
