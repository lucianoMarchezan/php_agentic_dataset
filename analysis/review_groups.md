# Manual review groups: instruction files that mention dependencies

41 of 100 repositories have at least one instruction file that matches the dependency keyword list (`DEP_TERMS` in `collect_dependency_data.rb`, which includes the general term `dependenc`). They are split into 4 groups for four reviewers: sizes 11, 10, 10, 10, stratified by project kind, random with a fixed seed (`analysis/split_for_review.py`).

**How to read an entry**
- *Selected because*: the agent evidence that put the repo in the dataset (from `README.md`).
- *Instruction files*: only files whose text matched a dependency keyword. The link points to the file at the commit that was analysed. *Matched terms* and *example lines* are what the keyword search found, so check them in context.
- Keyword matching is loose. A match may be about something else (for example "dependency injection").

## Group 1 (11 repositories)

### glpi-project/glpi

- Repository: https://github.com/glpi-project/glpi
- Selected because: [`.agents/skills/glpi-security-patch/SKILL.md`](https://github.com/glpi-project/glpi/blob/7376fc9adcbb5853c13ce17cb243d9f66ff1a984/.agents/skills/glpi-security-patch/SKILL.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 4
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [.github/copilot-instructions.md](https://github.com/glpi-project/glpi/blob/ec84a27/.github/copilot-instructions.md)
    - Matched terms: dependenc (2 matching lines)
    - Example line: make vendor                                         # Install PHP dependencies
  - [.agents/skills/glpi-security-triage/SKILL.md](https://github.com/glpi-project/glpi/blob/ec84a27/.agents/skills/glpi-security-triage/SKILL.md)
    - Matched terms: dependenc, outdated (2 matching lines)
    - Example line: Reproduction evidence must use the current [official Docker setup](https://github.com/glpi-project/docker-images) with a freshly pulled image of the latest patc
  - [.agents/skills/glpi-security-patch/SKILL.md](https://github.com/glpi-project/glpi/blob/ec84a27/.agents/skills/glpi-security-patch/SKILL.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: Require the complete skill package and its [regression-hunt](https://github.com/trailofbits/skills/tree/master/plugins/regression-hunt) dependency, including th

### humhub/humhub

- Repository: https://github.com/humhub/humhub
- Selected because: [Commit `81484bc`](https://github.com/humhub/humhub/commit/81484bc15f928948543a9c57a1f8c49efea5e274)
- Project kind: Instruction file and agent commits (4 agent commits in the latest 100)
- Instruction files in repo: 1
- Default agent file: `CLAUDE.md`
- Instruction files that mention dependencies:
  - [CLAUDE.md](https://github.com/humhub/humhub/blob/c80c131/CLAUDE.md) (default)
    - Matched terms: bump, dependenc (3 matching lines)
    - Example line: Every PR must include a changelog entry. In this core repo the changelog is `CHANGELOG.md` at the repository **root** (external modules use `docs/CHANGELOG.md`)

### Intervention/image

- Repository: https://github.com/Intervention/image
- Selected because: [Commit `694ccb3`](https://github.com/Intervention/image/commit/694ccb391885f6804516dcaa608e863c7ef35dc0)
- Project kind: Instruction file and agent commits (1 agent commits in the latest 100)
- Instruction files in repo: 1
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/Intervention/image/blob/ba8e204/AGENTS.md) (default)
    - Matched terms: dependenc (1 matching lines)
    - Example line: The project uses Composer to manage dependencies. These dependencies are installed automatically when using the Docker development environment.

### mautic/mautic

- Repository: https://github.com/mautic/mautic
- Selected because: [Commit `10a2340`](https://github.com/mautic/mautic/commit/10a2340c91096e998439cefee0c963096c664bdb)
- Project kind: Instruction file and agent commits (1 agent commits in the latest 100)
- Instruction files in repo: 4
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/mautic/mautic/blob/36f2e1d/AGENTS.md) (default)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Removed: MauticFactory (use dependency injection)
  - [.agents/skills/mautic-dev/SKILL.md](https://github.com/mautic/mautic/blob/36f2e1d/.agents/skills/mautic-dev/SKILL.md)
    - Matched terms: dependenc (2 matching lines)
    - Example line: - **Mautic's own PHPStan rules** live in `utils/phpstan/src/Rule/`, and each error message says what to do instead. In a controller that inherits `CommonControl

### monicahq/monica

- Repository: https://github.com/monicahq/monica
- Selected because: [`.claude/CLAUDE.md`](https://github.com/monicahq/monica/blob/d1e5cc6d490b9f0dece975dc5d2a56c17ee1ad78/.claude/CLAUDE.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 81 (only the first 10 were read)
- Default agent file: `.claude/CLAUDE.md`
- Instruction files that mention dependencies:
  - [.claude/CLAUDE.md](https://github.com/monicahq/monica/blob/87cd095/.claude/CLAUDE.md) (default)
    - Matched terms: dependenc, package.json (4 matching lines)
    - Example line: - PHP packages: run `composer show --direct` to list direct dependencies with versions, or `composer show <vendor/package>` for a single package.
  - [.claude/skills/changelog/SKILL.md](https://github.com/monicahq/monica/blob/87cd095/.claude/skills/changelog/SKILL.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - a dependency update with no visible effect;

### nextcloud/all-in-one

- Repository: https://github.com/nextcloud/all-in-one
- Selected because: [Commit `b73aba3`](https://github.com/nextcloud/all-in-one/commit/b73aba3ae452db17c38ec4167161239280a43081)
- Project kind: Instruction file and agent commits (8 agent commits in the latest 100)
- Instruction files in repo: 1
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/nextcloud/all-in-one/blob/ba60d33/AGENTS.md) (default)
    - Matched terms: dependenc (2 matching lines)
    - Example line: - Verify all dependencies against actual package registries before suggesting them. Do not use hallucinated or unverified package names.

### nextcloud/server

- Repository: https://github.com/nextcloud/server
- Selected because: [`AGENTS.md`](https://github.com/nextcloud/server/blob/6bffc7fea5bf42f98dcf71991fd122a0e33613e5/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/nextcloud/server/blob/564f594/AGENTS.md) (default)
    - Matched terms: dependenc (2 matching lines)
    - Example line: - Verify all dependencies against actual package registries before suggesting them. Do not use hallucinated or unverified package names.

### PrestaShop/PrestaShop

- Repository: https://github.com/PrestaShop/PrestaShop
- Selected because: [Commit `e2bea20`](https://github.com/PrestaShop/PrestaShop/commit/e2bea2064a9dd441393286a7bfb428754ab90570)
- Project kind: Instruction file and agent commits (13 agent commits in the latest 100)
- Instruction files in repo: 48 (only the first 10 were read)
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [.ai/skills/create-skill/SKILL.md](https://github.com/PrestaShop/PrestaShop/blob/9b8bff5/.ai/skills/create-skill/SKILL.md)
    - Matched terms: dependenc (2 matching lines)
    - Example line: See [`STRUCTURE.md` → SKILL.md project conventions](../../STRUCTURE.md#skillmd-project-conventions) for the full definition of these fields, the top-down depend

### Qloapps/QloApps

- Repository: https://github.com/Qloapps/QloApps
- Selected because: [`AGENTS.md`](https://github.com/Qloapps/QloApps/blob/8ca596c8a7247c45023ef64c08eac53e65ff1c2d/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 1
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/Qloapps/QloApps/blob/3e218eb/AGENTS.md) (default)
    - Matched terms: dependenc (2 matching lines)
    - Example line: Install dependencies:

### Sylius/Sylius

- Repository: https://github.com/Sylius/Sylius
- Selected because: [`AGENTS.md`](https://github.com/Sylius/Sylius/blob/af859b076dcfeb89bf3761648086404595c636e9/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 3
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/Sylius/Sylius/blob/af859b0/AGENTS.md) (default)
    - Matched terms: dependenc (3 matching lines)
    - Example line: - Run `composer install` to install PHP dependencies

### vimeo/psalm

- Repository: https://github.com/vimeo/psalm
- Selected because: [Commit `a7b08e5`](https://github.com/vimeo/psalm/commit/a7b08e5473aa7cdf96880fd543ce12e6f88793fd)
- Project kind: Instruction file and agent commits (29 agent commits in the latest 100)
- Instruction files in repo: 12 (only the first 10 were read)
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/vimeo/psalm/blob/deecc8e/AGENTS.md) (default)
    - Matched terms: bump, dependenc, lock file (3 matching lines)
    - Example line: get a PR to psalm/psalm-plugin-api that bumps its version and adds the changelog entry.
  - [.agents/skills/plugin-api-bc/SKILL.md](https://github.com/vimeo/psalm/blob/deecc8e/.agents/skills/plugin-api-bc/SKILL.md)
    - Matched terms: bump (8 matching lines)
    - Example line: description: Use when the "Check backward compatibility" CI check (roave/backward-compatibility-check) fails on a vimeo/psalm PR, or when a PR deliberately chan
  - [.agents/skills/merge-6x-into-master/SKILL.md](https://github.com/vimeo/psalm/blob/deecc8e/.agents/skills/merge-6x-into-master/SKILL.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: `composer install` in it (master's dependencies differ from 6.x's: psalm-plugin-api,
  - [.agents/skills/psalm-repro/SKILL.md](https://github.com/vimeo/psalm/blob/deecc8e/.agents/skills/psalm-repro/SKILL.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: may be stale, or for 6.x (its dependencies differ);

## Group 2 (10 repositories)

### coollabsio/coolify

- Repository: https://github.com/coollabsio/coolify
- Selected because: [`.agents/skills/configuring-horizon/SKILL.md`](https://github.com/coollabsio/coolify/blob/ea7d35a56fd2072ebb43c4d42b19b821cb88885b/.agents/skills/configuring-horizon/SKILL.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 31 (only the first 10 were read)
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/coollabsio/coolify/blob/2b9ad52/AGENTS.md) (default)
    - Matched terms: dependenc, npm install, package.json (5 matching lines)
    - Example line: 1. Starts a local Playwright server (`node node_modules/.bin/playwright run-server`) and launches a **headless Chromium** from `~/.cache/ms-playwright` (install
  - [.agents/skills/laravel-actions/SKILL.md](https://github.com/coollabsio/coolify/blob/2b9ad52/.agents/skills/laravel-actions/SKILL.md)
    - Matched terms: dependenc (2 matching lines)
    - Example line: - Call with dependency injection: `app(PublishArticle::class)->handle($id)`.
  - [.agents/skills/laravel-best-practices/SKILL.md](https://github.com/coollabsio/coolify/blob/2b9ad52/.agents/skills/laravel-best-practices/SKILL.md)
    - Matched terms: dependenc (2 matching lines)
    - Example line: \| Actions, services, dependencies, application structure \| [`rules/architecture.md`](rules/architecture.md) \|
  - [.agents/skills/socialite-development/SKILL.md](https://github.com/coollabsio/coolify/blob/2b9ad52/.agents/skills/socialite-development/SKILL.md)
    - Matched terms: composer require (1 matching lines)
    - Example line: - Installed via `composer require socialiteproviders/{name}`

### Dolibarr/dolibarr

- Repository: https://github.com/Dolibarr/dolibarr
- Selected because: [Commit `21bd6a6`](https://github.com/Dolibarr/dolibarr/commit/21bd6a664c833f3bd2279cb4bcfbc58ad33bcb9b)
- Project kind: Instruction file and agent commits (6 agent commits in the latest 100)
- Instruction files in repo: 15 (only the first 10 were read)
- Default agent file: `.agents/AGENTS.md`
- Instruction files that mention dependencies:
  - [.agents/AGENTS.md](https://github.com/Dolibarr/dolibarr/blob/e97e2ec/.agents/AGENTS.md) (default)
    - Matched terms: dependenc (2 matching lines)
    - Example line: - Do not introduce external dependencies without validation
  - [.agents/skills/skill-doli-devmodule/SKILL.md](https://github.com/Dolibarr/dolibarr/blob/e97e2ec/.agents/skills/skill-doli-devmodule/SKILL.md)
    - Matched terms: dependenc (2 matching lines)
    - Example line: -  Do not introduce external dependencies without validation
  - [.agents/skills/skill-doli-test-interactive/SKILL.md](https://github.com/Dolibarr/dolibarr/blob/e97e2ec/.agents/skills/skill-doli-test-interactive/SKILL.md)
    - Matched terms: dependenc (2 matching lines)
    - Example line: **Note on foreign key dependencies**: When deleting invoices/credit notes, ensure all related records (like discounts in `societe_remise_except`) are deleted fi
  - [.agents/skills/skill-doli-dev/SKILL.md](https://github.com/Dolibarr/dolibarr/blob/e97e2ec/.agents/skills/skill-doli-dev/SKILL.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: *   Dependency Check: Before modifying a file, search both `htdocs/core/lib/` and `htdocs/core/class/` to ensure similar methods or utilities are not already in

### elementor/elementor

- Repository: https://github.com/elementor/elementor
- Selected because: [Commit `9c7ffea`](https://github.com/elementor/elementor/commit/9c7ffea62d401078bec6c22611b86b220371589b)
- Project kind: Instruction file and agent commits (10 agent commits in the latest 100)
- Instruction files in repo: 21 (only the first 10 were read)
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/elementor/elementor/blob/fb923ce/AGENTS.md) (default)
    - Matched terms: dependenc, package.json (9 matching lines)
    - Example line: **Source of truth:** root [package.json](package.json) scripts (and [composer.json](composer.json) for PHPUnit). Prefer named scripts over raw `npm ci` / `compo
  - [.cursor/rules/testing.mdc](https://github.com/elementor/elementor/blob/fb923ce/.cursor/rules/testing.mdc)
    - Matched terms: dependenc, package.json (2 matching lines)
    - Example line: └── package.json
  - [.cursor/rules/development-workflow.mdc](https://github.com/elementor/elementor/blob/fb923ce/.cursor/rules/development-workflow.mdc)
    - Matched terms: dependenc (1 matching lines)
    - Example line: 5. Verify no circular dependencies
  - [.cursor/rules/git-rules.md](https://github.com/elementor/elementor/blob/fb923ce/.cursor/rules/git-rules.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Dependencies on other PRs (if any)

### koel/koel

- Repository: https://github.com/koel/koel
- Selected because: [`AGENTS.md`](https://github.com/koel/koel/blob/071385a7ea1055f786e8cde55a5f105dcd672d6e/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 8
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/koel/koel/blob/071385a/AGENTS.md) (default)
    - Matched terms: bump, dependenc, package.json (7 matching lines)
    - Example line: This is a Laravel application. Read `composer.json` and `package.json` for the exact package versions in use, and abide by them.
  - [CLAUDE.md](https://github.com/koel/koel/blob/071385a/CLAUDE.md)
    - Matched terms: bump, dependenc, package.json (7 matching lines)
    - Example line: This is a Laravel application. Read `composer.json` and `package.json` for the exact package versions in use, and abide by them.
  - [.github/copilot-instructions.md](https://github.com/koel/koel/blob/071385a/.github/copilot-instructions.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Do not change the application's dependencies without approval.
  - [.cursor/rules/laravel-boost.mdc](https://github.com/koel/koel/blob/071385a/.cursor/rules/laravel-boost.mdc)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Do not change the application's dependencies without approval.
  - [resources/assets/js/AGENTS.md](https://github.com/koel/koel/blob/071385a/resources/assets/js/AGENTS.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Always try to break Vue components into smaller, self-managed-state subcomponents. A component that hosts multiple stages, multiple modes, or multiple distinc
  - [resources/assets/js/CLAUDE.md](https://github.com/koel/koel/blob/071385a/resources/assets/js/CLAUDE.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Always try to break Vue components into smaller, self-managed-state subcomponents. A component that hosts multiple stages, multiple modes, or multiple distinc

### krayin/laravel-crm

- Repository: https://github.com/krayin/laravel-crm
- Selected because: [Commit `ae01142`](https://github.com/krayin/laravel-crm/commit/ae0114211617dbe67bbf1bf77c713e552888a145)
- Project kind: Instruction file and agent commits (2 agent commits in the latest 100)
- Instruction files in repo: 4
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/krayin/laravel-crm/blob/d8f5615/AGENTS.md) (default)
    - Matched terms: bump, dependenc (2 matching lines)
    - Example line: topmost unreleased version heading. Never invent a `#PR` number and never bump
  - [.github/skills/crm-package-development/SKILL.md](https://github.com/krayin/laravel-crm/blob/d8f5615/.github/skills/crm-package-development/SKILL.md)
    - Matched terms: bump (1 matching lines)
    - Example line: - **Do not bump the version constant as part of a feature or fix.**

### kuaifan/dootask

- Repository: https://github.com/kuaifan/dootask
- Selected because: [`.claude/skills/dootask-backup/SKILL.md`](https://github.com/kuaifan/dootask/blob/ef38e1e488018bd47f6bce6ee41f58056d638a01/.claude/skills/dootask-backup/SKILL.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 7
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [.claude/skills/dootask-release/SKILL.md](https://github.com/kuaifan/dootask/blob/ef38e1e/.claude/skills/dootask-release/SKILL.md)
    - Matched terms: bump, package.json, semver (7 matching lines)
    - Example line: node .claude/skills/dootask-release/scripts/version_bump.js --preview
  - [.claude/skills/dootask-backup/SKILL.md](https://github.com/kuaifan/dootask/blob/ef38e1e/.claude/skills/dootask-backup/SKILL.md)
    - Matched terms: package.json (1 matching lines)
    - Example line: - DooTask 版本：<取自 package.json 的 version>
  - [.claude/skills/dootask-install/SKILL.md](https://github.com/kuaifan/dootask/blob/ef38e1e/.claude/skills/dootask-install/SKILL.md)
    - Matched terms: composer.lock (1 matching lines)
    - Example line: \| `--relock` \| 删除 `node_modules`/`package-lock.json`/`vendor`/`composer.lock` 后重装 \| **谨慎**：仅在依赖锁损坏、用户明确要求重建锁时用，会拖慢安装 \|

### larastan/larastan

- Repository: https://github.com/larastan/larastan
- Selected because: [Commit `2e90a23`](https://github.com/larastan/larastan/commit/2e90a23e647aba39e4b9ca6c9705631af3ddc90a)
- Project kind: Instruction file and agent commits (2 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/larastan/larastan/blob/6a8aa3b/AGENTS.md) (default)
    - Matched terms: dependenc (7 matching lines)
    - Example line: the installed dependency. A separate `phpstan-src` checkout or the online API

### mongodb/laravel-mongodb

- Repository: https://github.com/mongodb/laravel-mongodb
- Selected because: [Commit `3953f87`](https://github.com/mongodb/laravel-mongodb/commit/3953f87d98cdbf56e4a7656d3a5f1ae03c1f7b64)
- Project kind: Instruction file and agent commits (1 agent commits in the latest 100)
- Instruction files in repo: 3
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/mongodb/laravel-mongodb/blob/0e1ac7e/AGENTS.md) (default)
    - Matched terms: dependenc, semver (5 matching lines)
    - Example line: prefer a change in Laravel or in a dependency when that unblocks a faithful implementation.

### pestphp/pest

- Repository: https://github.com/pestphp/pest
- Selected because: [Commit `accaf6e`](https://github.com/pestphp/pest/commit/accaf6ee37e0e7f8f62b7fda4c03e92168b8a814)
- Project kind: Instruction file and agent commits (11 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [.hod/skills/snapshots-update/SKILL.md](https://github.com/pestphp/pest/blob/e662d44/.hod/skills/snapshots-update/SKILL.md)
    - Matched terms: composer update (1 matching lines)
    - Example line: Run `XDEBUG_MODE=off composer update:snapshots` with a timeout of 1800 seconds. The command runs `REBUILD_SNAPSHOTS=true php bin/pest --update-snapshots --exclu

### rectorphp/rector

- Repository: https://github.com/rectorphp/rector
- Selected because: [`vendor/entropy/entropy/CLAUDE.md`](https://github.com/rectorphp/rector/blob/56e733444af19d0fb37f47f822c334eabdfe0f59/vendor/entropy/entropy/CLAUDE.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `vendor/entropy/entropy/CLAUDE.md`
- Instruction files that mention dependencies:
  - [vendor/entropy/entropy/CLAUDE.md](https://github.com/rectorphp/rector/blob/9a984e9/vendor/entropy/entropy/CLAUDE.md) (default)
    - Matched terms: dependenc (1 matching lines)
    - Example line: vendor/bin/composer-dependency-analyser     # unused/shadow dependencies (config: composer-dependency-analyser.php)

## Group 3 (10 repositories)

### doctrine/dbal

- Repository: https://github.com/doctrine/dbal
- Selected because: [Commit `3bc9626`](https://github.com/doctrine/dbal/commit/3bc962626901257fceab5d5b68deed5c7572528e)
- Project kind: Instruction file and agent commits (1 agent commits in the latest 100)
- Instruction files in repo: 1
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/doctrine/dbal/blob/4d4b832/AGENTS.md) (default)
    - Matched terms: composer update, dependenc, lock file, semver (2 matching lines)
    - Example line: `.doctrine-project.json` lists the release branches and their status. Each status names the branch of a semver release:

### laravel/socialite

- Repository: https://github.com/laravel/socialite
- Selected because: [`resources/boost/skills/socialite-development/SKILL.md`](https://github.com/laravel/socialite/blob/c6fea80b6dce985719d14034b9c9eb63a9af7fa1/resources/boost/skills/socialite-development/SKILL.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 1
- Default agent file: `resources/boost/skills/socialite-development/SKILL.md`
- Instruction files that mention dependencies:
  - [resources/boost/skills/socialite-development/SKILL.md](https://github.com/laravel/socialite/blob/c6fea80/resources/boost/skills/socialite-development/SKILL.md) (default)
    - Matched terms: composer require (1 matching lines)
    - Example line: - Installed via `composer require socialiteproviders/{name}`

### Leantime/leantime

- Repository: https://github.com/Leantime/leantime
- Selected because: [Commit `fdd6337`](https://github.com/Leantime/leantime/commit/fdd633718304524fa2bf7fec5cc36c4031a26218)
- Project kind: Instruction file and agent commits (88 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `CLAUDE.md`
- Instruction files that mention dependencies:
  - [CLAUDE.md](https://github.com/Leantime/leantime/blob/fdd6337/CLAUDE.md) (default)
    - Matched terms: bump, dependenc, lockfile, outdated, semver (10 matching lines)
    - Example line: ### 6. JavaScript Architecture (Outdated, Needs Componentization)
  - [.github/copilot-instructions.md](https://github.com/Leantime/leantime/blob/fdd6337/.github/copilot-instructions.md)
    - Matched terms: bump (1 matching lines)
    - Example line: - An update method not registered in `$dbUpdates`; `dbVersion` not bumped with it.

### livewire/livewire

- Repository: https://github.com/livewire/livewire
- Selected because: [Commit `7f1f08e`](https://github.com/livewire/livewire/commit/7f1f08e7b352c6b826dd58c4213139df5b4e66d0)
- Project kind: Instruction file and agent commits (24 agent commits in the latest 100)
- Instruction files in repo: 5
- Default agent file: `CLAUDE.md`
- Instruction files that mention dependencies:
  - [CLAUDE.md](https://github.com/livewire/livewire/blob/46705cf/CLAUDE.md) (default)
    - Matched terms: bump, dependenc, package.json (5 matching lines)
    - Example line: Run `composer setup` to install all dependencies (PHP, JS, ChromeDriver).
  - [docs/AGENTS.md](https://github.com/livewire/livewire/blob/46705cf/docs/AGENTS.md)
    - Matched terms: outdated (1 matching lines)
    - Example line: 7. **Check for outdated patterns** - Ensure Livewire 4 conventions

### MISP/MISP

- Repository: https://github.com/MISP/MISP
- Selected because: [Commit `d9eb725`](https://github.com/MISP/MISP/commit/d9eb725624ce5e05c256d506f9f26888583ae6ee)
- Project kind: Instruction file and agent commits (70 agent commits in the latest 100)
- Instruction files in repo: 1
- Default agent file: `CLAUDE.md`
- Instruction files that mention dependencies:
  - [CLAUDE.md](https://github.com/MISP/MISP/blob/d9eb725/CLAUDE.md) (default)
    - Matched terms: dependenc (1 matching lines)
    - Example line: ### PHP Dependencies

### opencart/opencart

- Repository: https://github.com/opencart/opencart
- Selected because: [`upload/assets/curlytag/AGENTS.md`](https://github.com/opencart/opencart/blob/68eab1933d3181f0155940821e866f594babc8f2/upload/assets/curlytag/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `.github/copilot-instructions.md`
- Instruction files that mention dependencies:
  - [.github/copilot-instructions.md](https://github.com/opencart/opencart/blob/68eab19/.github/copilot-instructions.md) (default)
    - Matched terms: dependenc (1 matching lines)
    - Example line: # Install dependencies
  - [upload/assets/curlytag/AGENTS.md](https://github.com/opencart/opencart/blob/68eab19/upload/assets/curlytag/AGENTS.md)
    - Matched terms: dependenc, package.json (3 matching lines)
    - Example line: `vp <name>` runs a built-in command. `vp run <name>` runs a `package.json` script or a `vite.config.ts` task. Scripts cannot overwrite built-ins, so `vp dev` an

### owncloud/core

- Repository: https://github.com/owncloud/core
- Selected because: [Commit `3a867c2`](https://github.com/owncloud/core/commit/3a867c2d89bae652a6f80a333a6f35eabc4f00c8)
- Project kind: Instruction file and agent commits (34 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/owncloud/core/blob/6da55c0/AGENTS.md) (default)
    - Matched terms: dependabot, dependenc (9 matching lines)
    - Example line: - `composer.json` - PHP dependencies
  - [CLAUDE.md](https://github.com/owncloud/core/blob/6da55c0/CLAUDE.md)
    - Matched terms: dependabot, dependenc (9 matching lines)
    - Example line: - `composer.json` - PHP dependencies

### symfony/symfony

- Repository: https://github.com/symfony/symfony
- Selected because: [`.agents/skills/bug-triage/SKILL.md`](https://github.com/symfony/symfony/blob/da0ade93262035cd8ea3d3a325f12b5299e6ea22/.agents/skills/bug-triage/SKILL.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 8
- Default agent file: `.agents/skills/bug-triage/SKILL.md`
- Instruction files that mention dependencies:
  - [.agents/skills/pr-review-merge-prep/SKILL.md](https://github.com/symfony/symfony/blob/2cf903f/.agents/skills/pr-review-merge-prep/SKILL.md)
    - Matched terms: bump, dependenc, version constraint (6 matching lines)
    - Example line: - Check every symbol the change borrows from another package against the version constraint of that package. The oldest version allowed may not have a symbol ad
  - [.agents/skills/merge-up/SKILL.md](https://github.com/symfony/symfony/blob/2cf903f/.agents/skills/merge-up/SKILL.md)
    - Matched terms: bump, dependenc, outdated (4 matching lines)
    - Example line: bumps and changelog updates of a tag. They go up with the next real change:
  - [.agents/skills/hardening-rule/SKILL.md](https://github.com/symfony/symfony/blob/2cf903f/.agents/skills/hardening-rule/SKILL.md)
    - Matched terms: composer require (1 matching lines)
    - Example line: throwaway `composer require phpstan/phpstan phpunit/phpunit` project, with fixtures for
  - [.agents/skills/pr-authoring/SKILL.md](https://github.com/symfony/symfony/blob/2cf903f/.agents/skills/pr-authoring/SKILL.md)
    - Matched terms: version constraint (1 matching lines)
    - Example line: - Review your own diff with the review skill, as if someone else had written it. Run the checks it asks a reviewer to run. Revert-verify each new test, probe th

### unopim/unopim

- Repository: https://github.com/unopim/unopim
- Selected because: [`packages/Webkul/AiAgent/AGENTS.md`](https://github.com/unopim/unopim/blob/da4a425dc110ba5b1041b96227b60bb3d09cc60a/packages/Webkul/AiAgent/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `.github/copilot-instructions.md`
- Instruction files that mention dependencies:
  - [.github/copilot-instructions.md](https://github.com/unopim/unopim/blob/7460213/.github/copilot-instructions.md) (default)
    - Matched terms: dependenc (1 matching lines)
    - Example line: Laravel Boost is already a dev dependency — set it up with:
  - [packages/Webkul/AiAgent/AGENTS.md](https://github.com/unopim/unopim/blob/7460213/packages/Webkul/AiAgent/AGENTS.md)
    - Matched terms: dependenc (3 matching lines)
    - Example line: - Dependency injection of `AgentService`

### woocommerce/woocommerce

- Repository: https://github.com/woocommerce/woocommerce
- Selected because: [Commit `341fed8`](https://github.com/woocommerce/woocommerce/commit/341fed8f1293c73f58dab6e46204adfa347bceb1)
- Project kind: Instruction file and agent commits (15 agent commits in the latest 100)
- Instruction files in repo: 36 (only the first 10 were read)
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/woocommerce/woocommerce/blob/354f6ef/AGENTS.md) (default)
    - Matched terms: dependenc, lockfile, npm install (10 matching lines)
    - Example line: - `plugins/woocommerce/src/` - Modern PHP with dependency injection, PSR-4 autoloading
  - [.cursor/rules/woo-build.mdc](https://github.com/woocommerce/woocommerce/blob/354f6ef/.cursor/rules/woo-build.mdc)
    - Matched terms: dependenc, lockfile, npm install (6 matching lines)
    - Example line: ## Installing dependencies and building
  - [.cursor/rules/woo-phpunit.mdc](https://github.com/woocommerce/woocommerce/blob/354f6ef/.cursor/rules/woo-phpunit.mdc)
    - Matched terms: dependenc (1 matching lines)
    - Example line: -   Ensure all dependencies are properly initialized in setUp()
  - [packages/js/CLAUDE.md](https://github.com/woocommerce/woocommerce/blob/354f6ef/packages/js/CLAUDE.md)
    - Matched terms: semver (1 matching lines)
    - Example line: **Significance (Semver):**
  - [.ai/skills/woocommerce-backend-dev/SKILL.md](https://github.com/woocommerce/woocommerce/blob/354f6ef/.ai/skills/woocommerce-backend-dev/SKILL.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: 6. **Dependency injection**: See [dependency-injection.md](dependency-injection.md) for DI container usage

## Group 4 (10 repositories)

### aureuserp/aureuserp

- Repository: https://github.com/aureuserp/aureuserp
- Selected because: [`AGENTS.md`](https://github.com/aureuserp/aureuserp/blob/69300d43f3df477a73942578651a5c5e6cde9efb/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/aureuserp/aureuserp/blob/69300d4/AGENTS.md) (default)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Do not change the application's dependencies without approval.
  - [.github/copilot-instructions.md](https://github.com/aureuserp/aureuserp/blob/69300d4/.github/copilot-instructions.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Do not change the application's dependencies without approval.

### bagisto/bagisto

- Repository: https://github.com/bagisto/bagisto
- Selected because: [Commit `06dce4b`](https://github.com/bagisto/bagisto/commit/06dce4bc1a802dd59d5b75c658a05432b3b4afda)
- Project kind: Instruction file and agent commits (1 agent commits in the latest 100)
- Instruction files in repo: 4
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/bagisto/bagisto/blob/d62dffa/AGENTS.md) (default)
    - Matched terms: composer.lock, dependenc, npm install (7 matching lines)
    - Example line: composer install                # Install PHP dependencies
  - [packages/Webkul/AGENTS.md](https://github.com/bagisto/bagisto/blob/d62dffa/packages/Webkul/AGENTS.md)
    - Matched terms: composer update, npm install (2 matching lines)
    - Example line: All core functionality lives in `packages/Webkul/`. Each package is a self-contained Laravel package with its own models, controllers, routes, views, migrations

### codeigniter4/CodeIgniter4

- Repository: https://github.com/codeigniter4/CodeIgniter4
- Selected because: [`.github/skills/forum-announcement/SKILL.md`](https://github.com/codeigniter4/CodeIgniter4/blob/743f5a3c8b92c670d623d3b54f044b899d66c3a0/.github/skills/forum-announcement/SKILL.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 3
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/codeigniter4/CodeIgniter4/blob/6e7452b/AGENTS.md) (default)
    - Matched terms: dependenc (2 matching lines)
    - Example line: - Dependencies should be injectable. When a framework service is used as a

### filamentphp/filament

- Repository: https://github.com/filamentphp/filament
- Selected because: [`.agents/skills/capturing-php-screenshots/SKILL.md`](https://github.com/filamentphp/filament/blob/98df73f0996ac671bdd6ffbc17ddf9a6d5166efb/.agents/skills/capturing-php-screenshots/SKILL.md)
- Project kind: Instruction file and agent commits (1 agent commits in the latest 100)
- Instruction files in repo: 37 (only the first 10 were read)
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/filamentphp/filament/blob/2418778/AGENTS.md) (default)
    - Matched terms: dependenc (1 matching lines)
    - Example line: Classic and Neo share the PHP/Composer installer, `.agents/toolchain laravel-php`. Their dependency installs, checks, and demos stay separate.
  - [laravel-php/AGENTS.md](https://github.com/filamentphp/filament/blob/2418778/laravel-php/AGENTS.md)
    - Matched terms: dependenc (2 matching lines)
    - Example line: - `filament/` is the Composer package `filament/laravel`, namespace `Filament`; `demo/` is its Laravel application with a symlinked Composer path dependency. Th
  - [ui/AGENTS.md](https://github.com/filamentphp/filament/blob/2418778/ui/AGENTS.md)
    - Matched terms: dependenc, package.json (2 matching lines)
    - Example line: - `core/` holds framework-free code and CSS, and `react/` the React components built on it. Together they are `@filament-hq/ui`; `package.json` `files` lists wh

### grokability/snipe-it

- Repository: https://github.com/grokability/snipe-it
- Selected because: [`AGENTS.md`](https://github.com/grokability/snipe-it/blob/4e0fa4acbc0216c35f7ae9982c3e05ed0dfbe1df/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/grokability/snipe-it/blob/412f70d/AGENTS.md) (default)
    - Matched terms: dependenc, lockfile, package.json (4 matching lines)
    - Example line: This application is a Laravel application that MUST run on PHP 8.2 through 8.5. `composer.json` requires `"php": "^8.2"` and `config.platform.php = "8.2"` keeps
  - [CLAUDE.md](https://github.com/grokability/snipe-it/blob/412f70d/CLAUDE.md)
    - Matched terms: dependenc, lockfile, package.json (4 matching lines)
    - Example line: This application is a Laravel application that MUST run on PHP 8.2 through 8.5. `composer.json` requires `"php": "^8.2"` and `config.platform.php = "8.2"` keeps

### nWidart/laravel-modules

- Repository: https://github.com/nWidart/laravel-modules
- Selected because: [Commit `b0ab21e`](https://github.com/nWidart/laravel-modules/commit/b0ab21ef74bb51990267dd65b8423ba51802bbf6)
- Project kind: Instruction file and agent commits (28 agent commits in the latest 100)
- Instruction files in repo: 5
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/nWidart/laravel-modules/blob/f155eb3/AGENTS.md) (default)
    - Matched terms: composer update (3 matching lines)
    - Example line: composer update-snapshots           # regenerate spatie snapshot files after intended output changes
  - [plugins/laravel-modules/skills/architecting-laravel-modules/SKILL.md](https://github.com/nWidart/laravel-modules/blob/f155eb3/plugins/laravel-modules/skills/architecting-laravel-modules/SKILL.md)
    - Matched terms: composer.lock, dependenc (4 matching lines)
    - Example line: 3. **Dependencies go one way.** If Invoices uses Customers, Customers never uses Invoices, directly or through a third module. A cycle means neither can be test
  - [plugins/laravel-modules/skills/upgrading-laravel-modules/SKILL.md](https://github.com/nWidart/laravel-modules/blob/f155eb3/plugins/laravel-modules/skills/upgrading-laravel-modules/SKILL.md)
    - Matched terms: composer update, dependenc (1 matching lines)
    - Example line: composer update laravel/framework nwidart/laravel-modules --with-all-dependencies

### openemr/openemr

- Repository: https://github.com/openemr/openemr
- Selected because: [Commit `aaf0edc`](https://github.com/openemr/openemr/commit/aaf0edc24601665c22fea81dccd94e952fa4911c)
- Project kind: Instruction file and agent commits (11 agent commits in the latest 100)
- Instruction files in repo: 3
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/openemr/openemr/blob/5238d62/AGENTS.md) (default)
    - Matched terms: bump, composer require, composer update, dependenc (12 matching lines)
    - Example line: composer update-twig-fixtures       # on host

### openmediavault/openmediavault

- Repository: https://github.com/openmediavault/openmediavault
- Selected because: [`AGENTS.md`](https://github.com/openmediavault/openmediavault/blob/4d370f54639872619d7f7d35a671a27a6d9e9897/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `AGENTS.md`
- Instruction files that mention dependencies:
  - [AGENTS.md](https://github.com/openmediavault/openmediavault/blob/874a7b0/AGENTS.md) (default)
    - Matched terms: dependenc (2 matching lines)
    - Example line: \| Dependency Management \| Composer (PHP), npm (JS) \|

### phpstan/phpstan

- Repository: https://github.com/phpstan/phpstan
- Selected because: [Commit `a028c26`](https://github.com/phpstan/phpstan/commit/a028c26a13a154d2d5d7cb6b4c19072152944a9f)
- Project kind: Instruction file and agent commits (5 agent commits in the latest 100)
- Instruction files in repo: 7
- Default agent file: `CLAUDE.md`
- Instruction files that mention dependencies:
  - [website/errors/CLAUDE.md](https://github.com/phpstan/phpstan/blob/47a5f8e/website/errors/CLAUDE.md)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Every time a configuration parameter is mentioned, link it to the correct documentation page. Consult `website/src/config-reference.md` to find the right anch
  - [website/infra/CLAUDE.md](https://github.com/phpstan/phpstan/blob/47a5f8e/website/infra/CLAUDE.md)
    - Matched terms: package.json (1 matching lines)
    - Example line: ├── package.json

### sebastianbergmann/phpunit

- Repository: https://github.com/sebastianbergmann/phpunit
- Selected because: [`tools/.php-scoper/vendor/humbug/php-scoper/AGENTS.md`](https://github.com/sebastianbergmann/phpunit/blob/d3d42c2ccb301915417384e6369f3b3044028e78/tools/.php-scoper/vendor/humbug/php-scoper/AGENTS.md)
- Project kind: Instruction file, no agent commits (0 agent commits in the latest 100)
- Instruction files in repo: 2
- Default agent file: `tools/.php-scoper/vendor/humbug/php-scoper/AGENTS.md`
- Instruction files that mention dependencies:
  - [tools/.php-scoper/vendor/humbug/php-scoper/AGENTS.md](https://github.com/sebastianbergmann/phpunit/blob/eb24025/tools/.php-scoper/vendor/humbug/php-scoper/AGENTS.md) (default)
    - Matched terms: dependenc (1 matching lines)
    - Example line: - Install dependencies with `make vendor`, not `composer install` (it requires `COMPOSER_ROOT_VERSION` to be set).

