#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

export GOCACHE="${GOCACHE:-$(pwd)/.cache/go-build}"
export GOFLAGS="${GOFLAGS:--buildvcs=false}"
mkdir -p "$GOCACHE"

go version || exit 1
for module in cli-kit run-kit tui-kit; do
  echo "== $module =="
  (cd "$module" && go build ./... && go vet ./... && go test ./...) || exit 1
done
