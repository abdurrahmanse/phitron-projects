#!/usr/bin/env bash
# One branch per research or task. See CONTRIBUTING.md.
set -euo pipefail

usage() {
  cat >&2 <<'EOF'
Usage:
  scripts/work.sh start  <research|project|docs|fix> <name>   new branch from the latest main
  scripts/work.sh finish                                      merge the current branch into main and push
EOF
  exit 1
}

die() { echo "error: $*" >&2; exit 1; }

require_clean() {
  [ -z "$(git status --porcelain)" ] || die "uncommitted changes; commit or stash them first"
}

update_main() {
  git switch main
  git pull --ff-only origin main
}

case "${1:-}" in
  start)
    [ $# -eq 3 ] || usage
    case "$2" in research|project|docs|fix) ;; *) usage ;; esac
    [[ "$3" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || die "name must be lowercase words joined by hyphens"
    require_clean
    update_main
    git switch -c "$2/$3"
    git push -u origin "$2/$3"
    ;;
  finish)
    [ $# -eq 1 ] || usage
    branch="$(git branch --show-current)"
    [ -n "$branch" ] && [ "$branch" != main ] || die "switch to the branch you want to finish"
    require_clean
    git push -u origin "$branch"
    update_main
    git merge --no-ff --no-edit "$branch"
    git push origin main
    ;;
  *)
    usage
    ;;
esac
