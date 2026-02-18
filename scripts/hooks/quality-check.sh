#!/usr/bin/env bash
# quality-check.sh — Stop hook to verify code quality before session ends
# Called by .claude/hooks.json when Claude stops working

echo "Running quality checks..."

ERRORS=0

# Check for type suppression in TypeScript files
if find . -name "*.ts" -o -name "*.tsx" 2>/dev/null | head -1 | grep -q .; then
  SUPPRESSIONS=$(grep -rn "as any\|@ts-ignore\|@ts-expect-error" --include="*.ts" --include="*.tsx" src/ 2>/dev/null | wc -l | tr -d ' ')
  if [ "$SUPPRESSIONS" -gt 0 ]; then
    echo "WARNING: Found $SUPPRESSIONS type suppression(s) in source files"
    ERRORS=$((ERRORS + SUPPRESSIONS))
  fi
fi

# Check for empty catch blocks
EMPTY_CATCHES=$(grep -rn "catch.*{[[:space:]]*}" --include="*.ts" --include="*.tsx" --include="*.js" src/ 2>/dev/null | wc -l | tr -d ' ')
if [ "$EMPTY_CATCHES" -gt 0 ]; then
  echo "WARNING: Found $EMPTY_CATCHES empty catch block(s)"
  ERRORS=$((ERRORS + EMPTY_CATCHES))
fi

# Check for console.log in source (not tests)
CONSOLE_LOGS=$(grep -rn "console\.log" --include="*.ts" --include="*.tsx" --include="*.js" src/ 2>/dev/null | grep -v "\.test\." | wc -l | tr -d ' ')
if [ "$CONSOLE_LOGS" -gt 0 ]; then
  echo "INFO: Found $CONSOLE_LOGS console.log statement(s) in source files"
fi

if [ $ERRORS -gt 0 ]; then
  echo "Quality check found $ERRORS issue(s). Please fix before committing."
  exit 1
fi

echo "Quality checks passed."
exit 0
