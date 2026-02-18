#!/usr/bin/env bash
set -euo pipefail

# scaffold.sh — Initialize a new project from this boilerplate
# Usage: ./scaffold.sh <project-name> [project-dir]

PROJECT_NAME="${1:?Usage: ./scaffold.sh <project-name> [project-dir]}"
PROJECT_DIR="${2:-$PROJECT_NAME}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -d "$PROJECT_DIR" ]; then
  echo "ERROR: Directory '$PROJECT_DIR' already exists."
  exit 1
fi

echo "Scaffolding project: $PROJECT_NAME"
echo "Target directory: $PROJECT_DIR"
echo ""

mkdir -p "$PROJECT_DIR"

cp -r "$SCRIPT_DIR/.claude" "$PROJECT_DIR/.claude"
cp -r "$SCRIPT_DIR/.github" "$PROJECT_DIR/.github"
cp -r "$SCRIPT_DIR/docs" "$PROJECT_DIR/docs"
cp -r "$SCRIPT_DIR/scripts" "$PROJECT_DIR/scripts"
cp "$SCRIPT_DIR/CLAUDE.md" "$PROJECT_DIR/CLAUDE.md"
cp "$SCRIPT_DIR/CLAUDE.local.md" "$PROJECT_DIR/CLAUDE.local.md"

if [[ "$OSTYPE" == "darwin"* ]]; then
  find "$PROJECT_DIR" -type f -name "*.md" -exec sed -i '' "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" {} +
else
  find "$PROJECT_DIR" -type f -name "*.md" -exec sed -i "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" {} +
fi

echo "$PROJECT_DIR/CLAUDE.local.md" >> "$PROJECT_DIR/.gitignore"
echo ".claude/activity.log" >> "$PROJECT_DIR/.gitignore"

chmod +x "$PROJECT_DIR/scripts/hooks/"*.sh

echo ""
echo "Project '$PROJECT_NAME' scaffolded in '$PROJECT_DIR/'"
echo ""
echo "Next steps:"
echo "  1. cd $PROJECT_DIR"
echo "  2. Edit CLAUDE.md — fill in project-specific details"
echo "  3. Edit CLAUDE.local.md — add your personal preferences"
echo "  4. Edit .claude/rules/*.md — customize rules for your stack"
echo "  5. Add ANTHROPIC_API_KEY to GitHub repo secrets (for PR review CI)"
echo "  6. Replace remaining {{placeholders}} in docs/"
echo "  7. git init && git add . && git commit -m 'chore: scaffold project with Claude Code boilerplate'"
echo ""
echo "Available commands (use in Claude Code):"
echo "  /tdd [feature]     — Start TDD workflow"
echo "  /review-pr [#]     — Review a pull request"
echo "  /debug [error]     — Debug an issue"
echo "  /release [version] — Run release workflow"
echo "  /onboard [module]  — Onboard to a codebase area"
