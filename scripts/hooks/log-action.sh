#!/usr/bin/env bash
# log-action.sh — Post-write hook to log file modifications
# Called by .claude/hooks.json after Write/Edit operations

ACTION="${1:-unknown}"
FILE_PATH="${2:-unknown}"
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
LOG_FILE=".claude/activity.log"

echo "[$TIMESTAMP] $ACTION: $FILE_PATH" >> "$LOG_FILE"
