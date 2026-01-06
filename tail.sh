#!/usr/bin/env bash
set -euo pipefail

# Follow Laravel log on host (equivalent to PowerShell Get-Content -Wait -Tail 0)
LOG_PATH="src/storage/logs/laravel.log"

if [[ ! -f "$LOG_PATH" ]]; then
  echo "Log file not found: $LOG_PATH" >&2
  exit 1
fi

tail -n 0 -F "$LOG_PATH"
