#!/usr/bin/env bash
set -euo pipefail

# Remove all ".git" directories recursively from current directory
# WARNING: This will delete git metadata in all nested repositories under the current directory.
find . -type d -name ".git" -prune -exec rm -rf {} +
