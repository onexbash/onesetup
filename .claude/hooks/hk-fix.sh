#!/usr/bin/env bash
# PostToolUse: format and lint the one file Claude just edited.
# Silent on success; on failure, hk's diagnostics go to Claude (exit 2).
f=$(jq -r '.tool_input.file_path // .tool_input.notebook_path // empty')
case "$f" in
"$CLAUDE_PROJECT_DIR"/*) ;; # only files inside this project
*) exit 0 ;;
esac
[ -f "$f" ] || exit 0 # file was deleted or moved
hk --cd "$CLAUDE_PROJECT_DIR" --quiet fix --safe -- "$f" >&2 || exit 2
