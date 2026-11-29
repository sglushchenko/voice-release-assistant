#!/bin/sh
# Rejects commits that credit an AI tool as author, committer or co-author.
# Used by the git hooks in .githooks (before a commit or a push leaves this machine) and by CI.
#
#   check-attribution.sh --message <file>     a commit message that is about to be committed
#   check-attribution.sh <rev-list arguments> existing commits, e.g. HEAD or main..dev
#
# Human co-authors are allowed: only the tools matched below are refused.
set -eu

tools='noreply@anthropic\.com|claude (code|sonnet|opus|haiku|fable)|copilot|chatgpt|openai|codex|cursoragent|gemini'
trailer="^[[:space:]]*(co-authored-by|assisted-by|generated-by):.*($tools)"
footer='^[^[:alnum:]]*generated (with|by) \[?(claude|chatgpt|codex|copilot|cursor|gemini)'

forbidden_lines() {
    grep -iE -e "$trailer" -e "$footer" || true
}

if [ "${1:-}" = "--message" ]; then
    # Everything below the scissors line is the diff shown by `git commit --verbose`.
    found=$(sed '/^# -* >8 -*/,$d' "$2" | grep -v '^#' | forbidden_lines)
    if [ -n "$found" ]; then
        printf 'Commit refused: the message credits an AI tool.\n%s\n' "$found" >&2
        exit 1
    fi
    exit 0
fi

[ "$#" -gt 0 ] || { echo "usage: $0 --message <file> | <rev-list arguments>" >&2; exit 2; }

commits=$(git rev-list "$@")
status=0
for commit in $commits; do
    found=$(
        git log -1 --format='%B' "$commit" | forbidden_lines
        git log -1 --format='author: %an <%ae>%ncommitter: %cn <%ce>' "$commit" |
            grep -iE "$tools" || true
    )
    if [ -n "$found" ]; then
        printf '%s credits an AI tool:\n%s\n' "$(git log -1 --format='%h %s' "$commit")" "$found" >&2
        status=1
    fi
done
exit "$status"
