# Claude Code Project Boilerplate

A ready-to-use project template for AI-assisted development with [Claude Code](https://www.anthropic.com/claude-code) and [OpenCode](https://github.com/opencode-ai/opencode). Based on workflows extracted from [how Anthropic's own teams use Claude Code](https://claude.com/blog/how-anthropic-teams-use-claude-code).

## What's Inside

```
.claude/
├── rules/              # Modular coding standards (code style, testing, security, git)
├── commands/           # Slash commands (/tdd, /review-pr, /debug, /release, /onboard)
└── hooks.json          # Lifecycle hooks (secret scanning, quality gates, action logging)

.github/workflows/
├── claude-pr-review.yml    # Automated PR review via Claude
└── validate-commands.yml   # CI validation for .claude/ config

docs/
├── architecture.md     # System design template
└── onboarding.md       # New contributor guide

scripts/hooks/          # Shell scripts for lifecycle hooks
CLAUDE.md               # Root project memory (team-shared)
CLAUDE.local.md         # Personal preferences (git-ignored)
scaffold.sh             # Initialize new projects from this template
```

## The 6 Workflows

This boilerplate encodes six workflows observed across Anthropic's engineering, design, security, and marketing teams:

| # | Workflow | Command | What It Does |
|---|----------|---------|-------------|
| 1 | **Codebase Onboarding** | `/onboard [module]` | Maps dependencies, key files, and data flow for any module |
| 2 | **TDD Development** | `/tdd [feature]` | Spec → pseudocode → failing tests → implementation → refactor |
| 3 | **Incident Debugging** | `/debug [error]` | Stack trace analysis → root cause → minimal fix → prevention |
| 4 | **PR Review** | `/review-pr [#]` | Automated code quality, security, and convention checks |
| 5 | **Release Management** | `/release [version]` | Pre-release validation → changelog → version bump → packaging |
| 6 | **Batch Automation** | Extensible via commands | CSV processing, ad generation, custom pipelines |

## Quick Start

### New project from scratch

```bash
git clone https://github.com/williamchenghu/anthropic-claude-code-wow.git
cd anthropic-claude-code-wow
./scaffold.sh my-new-project
cd my-new-project
```

### Add to an existing project

```bash
# Copy the pieces you need
cp -r .claude/ /path/to/your-project/
cp -r .github/ /path/to/your-project/
cp CLAUDE.md /path/to/your-project/
```

### After setup

1. Edit `CLAUDE.md` — fill in your project-specific details (build commands, architecture, conventions)
2. Edit `CLAUDE.local.md` — add your personal preferences (local URLs, test data)
3. Customize `.claude/rules/*.md` — adjust rules for your stack
4. Add `ANTHROPIC_API_KEY` to your GitHub repo secrets for automated PR reviews

## How It Works

### Memory Hierarchy

Claude Code reads instructions from a hierarchy of markdown files:

| File | Scope | Shared? |
|------|-------|---------|
| `CLAUDE.md` | Project-wide conventions | Yes, via git |
| `.claude/rules/*.md` | Topic-specific rules | Yes, via git |
| `CLAUDE.local.md` | Your personal preferences | No, git-ignored |

More specific rules take precedence over broader ones. Rules can be scoped to specific file paths using YAML frontmatter.

### Lifecycle Hooks

The `hooks.json` configures automated checks:

- **PreToolUse** — Scans for hardcoded secrets before any file write; evaluates bash command safety
- **PostToolUse** — Logs file modifications for audit trail
- **Stop** — Runs quality checks (type suppressions, empty catches, stray console.logs) before session ends

### CI/CD Integration

Two GitHub Actions workflows ship with the template:

- **claude-pr-review.yml** — Runs Claude Code on every PR to check code quality, security, and convention adherence
- **validate-commands.yml** — Validates `.claude/` directory structure (frontmatter, JSON syntax, no TODOs)

## Customization

### Adding a new slash command

Create a markdown file in `.claude/commands/`:

```markdown
---
description: What this command does
argument-hint: [arg-name]
allowed-tools: Read, Write, Edit, Bash(npm:*)
---

# Your Command: $1

Steps Claude should follow...
```

### Adding a path-scoped rule

Create a markdown file in `.claude/rules/` with paths frontmatter:

```markdown
---
paths:
  - "src/api/**/*.ts"
---

# API Development Rules

- All endpoints must include input validation
- Use the standard error response format
```

### Adding a lifecycle hook

Edit `.claude/hooks.json` to add new PreToolUse, PostToolUse, Stop, or SessionStart hooks.

## Sources

- [How Anthropic teams use Claude Code](https://claude.com/blog/how-anthropic-teams-use-claude-code) — the blog post this boilerplate is based on
- [Claude Code Memory Docs](https://docs.claude.com/en/docs/claude-code/memory) — official CLAUDE.md documentation
- [Everything Claude Code](https://github.com/affaan-m/everything-claude-code) — community configs and patterns

## License

MIT
