#!/usr/bin/env bash
# Brings the original project's changes into this copy as ONE commit.
# Used by .github/workflows/upstream-sync.yml; see the comments there.
#
#   upstream-sync.sh <upstream-ref> <include-workflow-files: true|false>
#
# A copy made with the "Deploy to Cloudflare" button shares no history
# with the original (Cloudflare uploads the files as a new commit), so a
# git merge has nothing to work from. Instead this applies the original's
# changes since the last update (base..upstream) with a three-way apply,
# which keeps the copy's own edits (like the database id Cloudflare wrote
# into wrangler.toml). The commit records which upstream commit it brought
# in ("Upstream-Commit: <sha>"), and that is the next run's base.
#
# Before the first update the base is the version of the original the
# copy was made from. It is found by content, not by the clock: of the
# original's commits from a few days around the copy's first commit, the
# one whose files differ least from that first commit. (Guessing by time
# alone picked the wrong commit when a change was merged while someone
# was deploying: the update then clashed or skipped that change.) A copy
# that does share history with the original, like a GitHub fork, uses the
# common ancestor instead, or the recorded commit when that is newer.
#
# Leaves the commit in place (no push) and writes key=value lines to
# $GITHUB_OUTPUT: status=current|updated|conflict, plus
# workflows=<files> (workflow changes left out) and conflicts=<files>.
set -euo pipefail
up=$(git rev-parse "$1")
include_workflows=$2
out=${GITHUB_OUTPUT:-/dev/stdout}

# The version of the original the copy was made from (first update only).
made_from() {
  # The copy's first commit with the app in it: Cloudflare's upload.
  local start made best="" best_n="" n c
  start=$(git log --reverse --format=%H -- worker.js | head -1)
  [ -n "$start" ] || start=$(git log --reverse --format=%H --author='cloudflare-workers-and-pages' | head -1)
  [ -n "$start" ] || start=$(git rev-list --max-parents=0 HEAD | tail -1)
  made=$(git log -1 --format=%ct "$start")
  for c in $(git rev-list --first-parent \
      --since="$(date -u -d "@$((made - 3 * 86400))" +%Y-%m-%dT%H:%M:%SZ)" \
      --until="$(date -u -d "@$((made + 86400))" +%Y-%m-%dT%H:%M:%SZ)" "$up") \
      $(git rev-list -1 --first-parent --before="@$made" "$up"); do
    n=$(git diff --numstat "$c" "$start" | awk '{ s += ($1 == "-" ? 1 : $1 + $2) } END { print s + 0 }')
    if [ -z "$best_n" ] || [ "$n" -lt "$best_n" ]; then best=$c best_n=$n; fi
  done
  echo "$best"
}

base=$(git log --format='%(trailers:key=Upstream-Commit,valueonly,separator=)' | grep -m1 . || true)
# Shared history (a fork, or a copy that kept the original's commits).
mb=$(git merge-base HEAD "$up" 2>/dev/null || true)
if [ -n "$mb" ] && { [ -z "$base" ] || git merge-base --is-ancestor "$base" "$mb" 2>/dev/null; }; then
  base=$mb
fi
if [ -z "$base" ]; then
  base=$(made_from)
  [ -n "$base" ] || { echo "::error::Couldn't tell which version of the original this copy was made from."; exit 1; }
fi

if [ "$(git rev-parse "$base")" = "$up" ]; then
  echo "status=current" >> "$out"; exit 0
fi

if ! git diff --binary "$base" "$up" -- . ':!.github/workflows' | git apply --3way --index --allow-empty; then
  echo "conflicts=$(git diff --name-only --diff-filter=U | paste -sd ' ' -)" >> "$out"
  git reset -q --hard
  echo "status=conflict" >> "$out"; exit 0
fi

# Workflow files are taken whole from the original, not merged, so ones
# left behind on an earlier run (no token then) catch up too. The copy's
# own extra workflows stay.
if [ "$include_workflows" = true ]; then
  git checkout "$up" -- .github/workflows
  git diff --name-only --diff-filter=D "$base" "$up" -- .github/workflows | xargs -r git rm -q --ignore-unmatch --
else
  echo "workflows=$(git diff --name-only --diff-filter=AM HEAD "$up" -- .github/workflows | paste -sd ' ' -)" >> "$out"
fi

git commit -q --allow-empty -m "Update from the original Arthatula" -m "Upstream-Commit: $up"
echo "status=updated" >> "$out"
