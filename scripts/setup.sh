#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

command -v mise >/dev/null 2>&1 || { echo "setup: mise is required." >&2; exit 2; }
mise install --locked go prek dagger gitleaks committed
mise exec -- prek validate-config .pre-commit-config.yaml
if [[ ! -S ${SSH_AUTH_SOCK:-} ]] || ! mise exec -- prek prepare-hooks; then
  echo "setup: preparing the shared hooks requires an SSH agent with read access to the hook repository." >&2
  exit 2
fi
git config --local core.hooksPath .githooks
printf '%s\n' "setup OK: commit checks and full pre-push CI are connected."
