# Next steps

## RQ1: instruction files
- Hand-code the ~62 instruction files with a 4-level rubric: none / setup only / constraint ("don't change dependencies without approval") / explicit instruction to update, audit or review dependencies.
- Use keywords only to pick candidate lines; build a review sheet with context for the coders.
- Have two people label and report their agreement.
- Tighten the keyword list: ignore "dependency injection", treat install commands as setup, make `composer install` consistent with `npm install`.
- Read every instruction file in the 9 repos with more than 10 (the script stops at 10).

## Data collection
- Add a pass over merged PRs to catch agent commits the script misses (e.g. RSS-Bridge, Snipe-IT).
- Check full history for agent commits, not just the latest 100.
- Agree on the rule behind "36 projects with a PHP runtime" (the script finds 90) and use one cut-off date everywhere.

## RQ2: agent commits on manifest files
- Split manifest commits by author: human, dependency bot (Dependabot or Renovate), or agent.

## RQ3: comparison with non-agentic practice
- Find the date each repo introduced agents and compare manifest-change frequency before and after (needs full manifest history).

## RQ4: PHP2Shell
- Get the PHP2Shell disclosure date and plot weekly agent commits by file type (composer, Docker, CI) with that date marked.
- Compare repos that pin PHP strictly (Docker or `composer.json` platform) with those that only set a constraint.

## RQ5: survey
- Use the project-kind groups to choose maintainers to survey.
