#!/usr/bin/env bash
# Stop hook: before Claude ends a turn, the whole test suite (about 30 s) must pass.
# Exit 2 sends the failures back and Claude keeps working; exit 0 lets it stop.
# A turn that changed no Ruby, view, config, db or test file skips the run, and
# after three failed tries in one session it gives up, so an impossible check
# can't loop forever (CI still runs the suite before any merge).

input=$(cat)
cd "${CLAUDE_PROJECT_DIR:-$(dirname "$0")/../..}" || exit 0

changed=$(git status --porcelain -- app config db lib test Gemfile Gemfile.lock 2>/dev/null)
committed=$(git diff --name-only origin/master...HEAD -- app config db lib test Gemfile Gemfile.lock 2>/dev/null)
session=$(printf '%s' "$input" | jq -r '.session_id // "none"')
tries="$(git rev-parse --git-dir)/claude-stop-tries-$session"
[[ -z $changed && -z $committed ]] && { rm -f "$tries"; exit 0; }

count=$(( $(cat "$tries" 2>/dev/null || echo 0) + 1 ))
if (( count > 3 )); then
    echo "Tests still fail after three tries; stopping. Run bin/rails test before merging." >&2
    exit 0
fi

command -v rbenv >/dev/null && eval "$(rbenv init - bash)"
if output=$(bin/rails test 2>&1); then
    rm -f "$tries"
    echo "Tests pass."
    exit 0
fi

echo "$count" > "$tries"
printf '%s\n' "$output" | grep -E -A12 'Failure:|Error:' | head -80 >&2
printf '%s\n' "$output" | tail -3 >&2
echo "Tests fail (try $count of 3): fix them before finishing." >&2
exit 2
