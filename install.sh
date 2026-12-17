#!/usr/bin/env bash
# Usage: bash install.sh [--cron]   (--cron adds an hourly report)
set -euo pipefail
ROOT=$(cd "$(dirname "$0")" && pwd)
chmod +x "$ROOT/bin/shmt" "$ROOT/tests/run_tests.sh"
mkdir -p "$HOME/.local/bin"
ln -sf "$ROOT/bin/shmt" "$HOME/.local/bin/shmt"
echo "Installed: $HOME/.local/bin/shmt"
if [[ ${1:-} == --cron ]]; then
  old=$(crontab -l 2>/dev/null | grep -v '# shmt-report' || true)
  printf '%s\n0 * * * * "%s/bin/shmt" report >/dev/null 2>&1 # shmt-report\n' "$old" "$ROOT" | crontab -
  echo "Hourly report scheduled"
fi
