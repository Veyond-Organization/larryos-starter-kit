#!/usr/bin/env bash
# LarryOS hook: never delete a file.
#
# Claude Code runs this script just before every shell command (see .claude/settings.json).
# It reads the request on standard input. If the command would delete something, the script
# exits with code 2 and a message; Claude Code then refuses the command, in every permission
# mode, and shows Claude the reason. Any other command passes (exit 0).
#
# The reason for the rule is in guardrails/deleting.md. Files move to recycling/ instead.

payload="$(cat)"

# Look only at the tool's request, not at the session details that come before it.
request="${payload#*\"tool_input\"}"

# Delete commands of bash, cmd and PowerShell, as whole words.
delete_words='(^|[^[:alnum:]_.-])(rm|rmdir|unlink|shred|del|erase|rd|remove-item)([^[:alnum:]_.-]|$)'
# Other ways to delete: git clean, and find ... -delete.
delete_other='git[[:space:]]+clean|[[:space:]]-delete([^[:alnum:]_-]|$)'

if printf '%s' "$request" | grep -qiE "$delete_words|$delete_other"; then
  echo "Blocked: LarryOS never deletes files. Move the file to the recycling folder instead, or ask the user to delete it (guardrails/deleting.md)." >&2
  exit 2
fi

exit 0
