#!/usr/bin/env bash
# scan-secrets.sh — Pre-write hook to catch accidental secret commits
# Called by .claude/hooks.json before any Write/Edit operation

FILE_PATH="${1:-}"

if [ -z "$FILE_PATH" ]; then
  exit 0
fi

# Patterns that suggest hardcoded secrets
PATTERNS=(
  'AKIA[0-9A-Z]{16}'                    # AWS Access Key
  'sk-[a-zA-Z0-9]{48}'                  # OpenAI/Anthropic API Key
  'ghp_[a-zA-Z0-9]{36}'                 # GitHub Personal Access Token
  'gho_[a-zA-Z0-9]{36}'                 # GitHub OAuth Token
  'password\s*[:=]\s*["\x27][^"\x27]+'  # Hardcoded passwords
  'secret\s*[:=]\s*["\x27][^"\x27]+'    # Hardcoded secrets
  'token\s*[:=]\s*["\x27][^"\x27]+'     # Hardcoded tokens
)

FOUND=0
for pattern in "${PATTERNS[@]}"; do
  if grep -qiE "$pattern" "$FILE_PATH" 2>/dev/null; then
    echo "WARNING: Potential secret found in $FILE_PATH matching pattern: $pattern"
    FOUND=1
  fi
done

if [ $FOUND -eq 1 ]; then
  echo "BLOCKED: File contains potential secrets. Use environment variables instead."
  exit 1
fi

exit 0
