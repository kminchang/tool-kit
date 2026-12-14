#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
export MISE_LOCKED=1 DAGGER_NO_NAG=1

target=${PRE_COMMIT_TO_REF:-HEAD}

repo=ssh://forgejo/kminchang/conventions.git
rev=$(git show "$target:.pre-commit-config.yaml" | awk -v repo="$repo" '
  $1 == "-" && $2 == "repo:" { selected = ($3 == repo) }
  selected && $1 == "rev:" && !found { print $2; found=1 }
') || exit 2
if [[ ! $rev =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "CI: the target commit must pin the shared hooks to a release tag." >&2
  exit 2
fi

if [[ ! -S ${SSH_AUTH_SOCK:-} ]]; then
  echo "CI: an SSH agent socket is required to fetch the shared checks." >&2
  exit 2
fi

if ! git fetch --quiet origin +refs/heads/main:refs/remotes/origin/main; then
  printf 'CI: could not refresh origin/main for pr-scope.\n' >&2
  exit 2
fi

cache="${XDG_CACHE_HOME:-$HOME/.cache}/conventions/ci"
module="$cache/$rev"
if [[ ! -f $module/ci/run.sh ]]; then
  mkdir -p "$cache" || exit 2
  lock="$module.lock"
  (
    if ! mkdir "$lock"; then
      printf 'CI: cannot acquire module cache lock: %s\n' "$lock" >&2
      echo 'CI: confirm the other run has ended before removing the lock directory.' >&2
      exit 2
    fi
    trap 'rm -rf -- "$lock"' EXIT
    trap 'exit 2' HUP INT TERM
    if [[ ! -f $module/ci/run.sh ]]; then
      [[ ! -e $module ]] || exit 2
      git clone --depth 1 --branch "$rev" "$repo" "$lock/clone" || exit 2
      [[ -f $lock/clone/ci/run.sh ]] || exit 2
      mv "$lock/clone" "$module" || exit 2
    fi
  ) || exit 2
fi
exec mise exec -- bash "$module/ci/run.sh" --tools go "$@"
