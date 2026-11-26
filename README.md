# claude-setup

My personal, project-independent Claude Code setup: the plugins, skills and tools I want in **every**
session, cloud or local, for any project. `manifest.conf` is the single source of truth and
`install.sh` applies it.

## How it runs

- **Cloud sessions:** the personal *Default* cloud environment has a setup script that clones this repo
  and runs `install.sh` whenever a container is built fresh. That applies to every project that uses
  the Default environment. It only needs `git` and network access to GitHub, npm and PyPI.
- **Local machine:**
  ```bash
  git clone https://github.com/CrisBustamante/claude-setup && bash claude-setup/install.sh
  ```
- `install.sh` is idempotent and always exits 0: a failing step is reported as a warning and skipped, so
  it can never block a session from starting. Re-run it any time.
- Changes only reach a cloud session when its container is built fresh (not on a resume), and a session
  that is already running does not see newly installed skills.

## Changing the setup

Edit `manifest.conf`, push, done. One entry per line (`#` starts a comment):

| Entry | Effect |
|---|---|
| `marketplace <owner/repo>` | Add a Claude Code plugin marketplace. |
| `plugin <plugin>@<marketplace-name>` | Install a plugin at user scope. Tracks the marketplace's default branch (not pinned). |
| `skills <owner/repo> <commit\|HEAD> <path>...` | Copy skill folders into `~/.claude/skills`, pinned to a commit. Use `.` when the repo root is the skill. |
| `local <name>` | Copy `skills/<name>/` from this repo into `~/.claude/skills`. |
| `manual <skill>` | Make an installed skill user-invoke-only (`disable-model-invocation`): it runs only when I type `/<skill>`. |
| `env <NAME> <value>` | Set an env var for Claude sessions through `~/.claude/settings.json`. |
| `npm <package>` / `uvtool <package> [cmd]` | Install a global npm package / a `uv` tool, optionally running a post-install command. |

- **Update a pinned skill:** bump its commit hash.
- **Remove something:** delete its line. Containers are disposable, so the next fresh one simply won't have it.
  A machine that already installed it keeps it until you remove it by hand (`claude plugin uninstall ...` or delete
  the folder under `~/.claude/skills`).
- **Before adding anything:** read what it would run. Plugins can register hooks that execute code in every session.
  Prefer pure-markdown skills, pin them, and skip bundles with large hook sets.

## What is installed

### Workflow and general coding
| Source | How | Notes |
|---|---|---|
| obra/superpowers | plugin | Planning, TDD, debugging, review. Registers a SessionStart hook. |
| anthropics/skills | plugin `example-skills` | frontend-design, doc-coauthoring, canvas-design, ... |
| ponytail (DietrichGebert) | plugin | "Simplest solution" mode. Local Node hooks (SessionStart, SubagentStart, UserPromptSubmit); writes a local CSV ledger; webhook off by default. |
| multica-ai/andrej-karpathy-skills | plugin | Karpathy-style coding guidelines. |
| ciembor/agent-rules-books | 3 skills, pinned | clean-code, refactoring, a-philosophy-of-software-design. |
| upstash/context7 | plugin | Live library docs. |
| yamadashy/repomix | plugin + npm CLI | Pack a repo for context. |
| Graphify-Labs/graphify | `uv tool` + `graphify install` | `/graphify` codebase knowledge graph. |

### Kotlin, Compose, KMP, Android
| Source | How | Notes |
|---|---|---|
| Kotlin/kotlin-agent-skills | plugin | Official JetBrains: AGP 9 migration, native build performance, CocoaPods to SPM, Java to Kotlin. |
| chrisbanes/skills | 5 skills, pinned | compose-state-and-effects, compose-component-design, compose-ui-testing-patterns, kotlin-concurrency-and-flow, kotlin-control-flow. Its workflow skills are left out (overlap superpowers). |
| android/skills (Google) | 6 skills, pinned | jetpack-compose-performance, adaptive, litert-runtime, android-permissions-security, edge-to-edge, testing-setup. |
| mmiani/kotlin-kmp-claude-agent-skills | 5 skills, pinned | KMP code review, data layer, testing, platform bridges, state management. Its orchestration hooks and agents are not installed. |
| jeffallan/claude-skills | 1 skill, pinned | `kotlin-specialist` only (not its ticket-guard hooks). |

### Web, design and UI
| Source | How | Notes |
|---|---|---|
| nextlevelbuilder/ui-ux-pro-max-skill | plugin | UI/UX design skills. |
| pbakaus/impeccable | plugin | Design skills. Registers SessionStart, PostToolUse (Edit/Write) and Stop hooks that run a local script. |
| heydamir/unslop | plugin | Turns AI-looking UI into a designed one. Pure skill. |
| lackeyjb/playwright-skill | plugin | Browser automation and testing. |
| vercel-labs/agent-skills | 5 skills, pinned | web-design-guidelines, react-best-practices, composition-patterns, react-view-transitions, writing-guidelines. |
| GoogleChrome/modern-web-guidance | plugin | Web platform guidance from the Chrome team. Anonymous telemetry is **disabled** with `env DISABLE_TELEMETRY=1` (a generic variable that other tools may also honor). |

### Security
| Source | How | Notes |
|---|---|---|
| trailofbits/skills | 6 plugins | insecure-defaults, differential-review, sharp-edges, variant-analysis, audit-context-building, supply-chain-risk-auditor. |
| murphyaidanbusiness-ux/condom | 1 skill, pinned, **manual-only** | Pre-launch security and legal audit. Its checks `curl` the user's own live site, so it only runs when I type `/condom`. |

### Writing
| Source | How | Notes |
|---|---|---|
| hardikpandya/stop-slop | 1 skill, pinned | Sentence-level prose cleanup. |
| `skills/storyscope-narrative` (mine) | local | Reviews or plans fiction at the narrative-structure level against the 30 core human-vs-AI features of *StoryScope* (Russell et al., COLM 2026, arXiv 2604.03136). Not an AI detector. |

## Looked at and not installed

| Repo | Why not |
|---|---|
| claude-mem | Persistent memory with hooks on nearly every event; pointless in disposable containers. Local use only. |
| tdd-guard | Per-project setup; no Kotlin/Gradle reporter that I could confirm. Revisit for Python projects. |
| ecc | About 1,000 skills and a broad hook set; overlaps superpowers. |
| caveman | Optional terse-reply style; changes how replies read. |
| mattpocock/skills | Overlaps superpowers. Its `git-guardrails` hook would also block pushes made on my behalf. |
| hallmark, taste-skill | Overlap the design skills above; hallmark also adds a lint hook on every markup edit. |
| github/github-mcp-server | Already provided in cloud sessions. |
| awesome-claude-code, awesome-claude-skills | Link lists, nothing to install. |
| hermes-agent, paperclip | Standalone agent products, not skills. |
| dpconde/claude-android-skill, alinaqi/maggy `android-kotlin` | Android-only and assume Hilt. |
| expo/skills, software-mansion-labs/skills, vercel `react-native-skills`, claude-flutter-skill | React Native / Flutter, not my stack. |
| awesome-gamedev-agent-skills | Game development. |
