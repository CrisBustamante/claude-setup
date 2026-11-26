# claude-setup

Personal, project-independent Claude Code setup: plugins, skills and tools I want in every
session (cloud or local). `manifest.conf` is the single source of truth; `install.sh` applies it.

```bash
git clone https://github.com/crisbustamante/claude-setup && bash claude-setup/install.sh
```

The script is idempotent and never exits non-zero, so a failed step is reported but cannot
block a session from starting. Re-run it any time to pick up manifest changes.

## What is installed

| Source | How | Notes |
|---|---|---|
| obra/superpowers | plugin | Workflow skills (plan, TDD, debug, review). Registers a SessionStart hook. |
| anthropics/skills | plugin `example-skills` | frontend-design, doc-coauthoring, canvas-design, ... |
| upstash/context7 | plugin | Live library docs. |
| lackeyjb/playwright-skill | plugin | Browser automation. |
| nextlevelbuilder/ui-ux-pro-max-skill | plugin | UI/UX design skills. |
| pbakaus/impeccable | plugin | Design skills. Registers SessionStart/PostToolUse(Edit\|Write)/Stop hooks that run a local script. |
| trailofbits/skills | 6 plugins | insecure-defaults, differential-review, sharp-edges, variant-analysis, audit-context-building, supply-chain-risk-auditor. |
| DietrichGebert/ponytail | plugin | "Simplest solution" mode. Local Node hooks (SessionStart, SubagentStart, UserPromptSubmit); writes a local CSV ledger, webhook off by default. |
| heydamir/unslop | plugin | Turns AI-looking UI into a designed one. Pure skill. |
| multica-ai/andrej-karpathy-skills | plugin | Karpathy-style coding guidelines. |
| GoogleChrome/modern-web-guidance | plugin | Up-to-date web platform guidance from the Chrome team. Anonymous telemetry **disabled** via `env DISABLE_TELEMETRY=1` (note: this variable is generic and may also be honored by other tools). |
| murphyaidanbusiness-ux/condom | copied, pinned, **manual-only** | Pre-launch security/legal audit. Its checks `curl` the user's own live site, so it is set `disable-model-invocation`: run it deliberately with `/condom`. |
| ciembor/agent-rules-books | 3 skills copied, pinned | clean-code, refactoring, a-philosophy-of-software-design. |
| Kotlin/kotlin-agent-skills | plugin | Official JetBrains Kotlin skills (AGP 9 migration, native build perf, CocoaPods→SPM, Java→Kotlin). |
| chrisbanes/skills | 5 copied, pinned | compose-state-and-effects, compose-component-design, compose-ui-testing-patterns, kotlin-concurrency-and-flow, kotlin-control-flow. |
| android/skills (Google) | 6 copied, pinned | jetpack-compose-performance, adaptive, litert-runtime, android-permissions-security, edge-to-edge, testing-setup. |
| mmiani/kotlin-kmp-claude-agent-skills | 5 copied, pinned | KMP code-review, data-layer, testing, platform bridges, state management. Its orchestration hooks/agents are not installed. |
| jeffallan/claude-skills | 1 copied, pinned | kotlin-specialist only (not its ticket-guard hooks). |
| yamadashy/repomix | plugin + npm CLI | Repo packing. |
| hardikpandya/stop-slop | copied, pinned | Prose cleanup. |
| vercel-labs/agent-skills | copied, pinned | React / web design / writing guideline skills (Vercel deploy skills and react-native-skills left out: not this stack). |
| Graphify-Labs/graphify | `uv tool install graphifyy` + `graphify install` | `/graphify` codebase knowledge graph. |

## My own skills (`skills/`)
| Skill | Based on | What it does |
|---|---|---|
| `storyscope-narrative` | Russell et al., *StoryScope*, COLM 2026 (arXiv 2604.03136) | Reviews or plans fiction at the narrative-structure level against the 30 core human-vs-AI features. Not an AI detector. |

## Not installed (on purpose)
Mobile/Kotlin round: dpconde/claude-android-skill and alinaqi/maggy android-kotlin (Android-only, assume Hilt; the app uses manual DI),
expo/skills, software-mansion-labs/skills, Arcturus91/claude-flutter-skill (React Native / Flutter, not this stack),
awesome-gamedev-agent-skills (game dev). Earlier rounds:
claude-mem (pointless in disposable containers; local only), tdd-guard (per project), ecc (overlaps superpowers, ~1000 skills), github-mcp-server
(already available), the two awesome-lists (indexes only), hermes-agent / paperclip (standalone
agent products), caveman (optional).

## Notes
- Plugin installs track each marketplace's default branch (not pinned). Copied skills are pinned
  to a commit in `manifest.conf`; bump the hash to update.
- Third-party hooks run code in your sessions. Review a plugin before adding it here.
