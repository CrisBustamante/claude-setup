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
| yamadashy/repomix | plugin + npm CLI | Repo packing. |
| hardikpandya/stop-slop | copied, pinned | Prose cleanup. |
| vercel-labs/agent-skills | copied, pinned | React / web design / writing guideline skills (Vercel deploy skills left out). |
| Graphify-Labs/graphify | `uv tool install graphifyy` + `graphify install` | `/graphify` codebase knowledge graph. |

## Not installed (on purpose)
claude-mem, tdd-guard (test separately first), ecc (overlaps superpowers), github-mcp-server
(already available), the two awesome-lists (indexes only), hermes-agent / paperclip (standalone
agent products), ponytail, caveman (not vetted).

## Notes
- Plugin installs track each marketplace's default branch (not pinned). Copied skills are pinned
  to a commit in `manifest.conf`; bump the hash to update.
- Third-party hooks run code in your sessions. Review a plugin before adding it here.
