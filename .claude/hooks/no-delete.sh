#!/usr/bin/env bash
# LarryOS hook: refuse the common ways to delete a file.
#
# Claude Code runs this script just before every shell command (see .claude/settings.json).
# It reads the request on standard input. If the command would delete something, the script
# exits with code 2 and a message; Claude Code then refuses the command, in every permission
# mode, and shows Claude the reason. Any other command passes (exit 0).
#
# This is a safety net for the usual delete commands, not a wall: a command written to hide
# a delete can still get through. The rule itself is in guardrails/deleting.md.

payload="$(cat)"

# Take the command text out of the request and undo the JSON escaping.
command="$(printf '%s' "$payload" \
  | sed -nE 's/.*"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' \
  | sed -E 's/\\"/"/g; s/\\n/ ; /g; s/\\t/ /g; s/\\\\/\\/g')"

q="[\"']"

# 1. A delete command where a command starts: at the beginning, after ; & | ( { ` $(,
#    after sudo, xargs, exec, nohup, git, -exec, or inside bash -c, cmd /c or -Command "...".
start="(^|[;&|({\`]|\\\$\\(|(^|[[:space:]])(sudo|xargs|exec|nohup|git|then|do|else)|[[:space:]](-c|/c|-command|-exec))[[:space:]]*${q}?[[:space:]]*"
word="([^[:space:];&|\"'\`]*/)?(rm|rmdir|unlink|shred|del|erase|rd|ri|remove-item)([[:space:];&|)\"'\`]|$)"

# 2. Deletes from inside a script: PowerShell .Delete(), Python os.remove / shutil.rmtree /
#    .unlink(), Node fs.unlinkSync / fs.rmSync and similar.
script='(\.|::)delete\(|os\.(remove|unlink|rmdir|removedirs)\(|shutil\.rmtree|\.(unlink|rm|rmdir)(sync)?\('

# 3. Other delete forms: git clean, find ... -delete.
other='git[[:space:]]+clean|[[:space:]]-delete([^[:alnum:]_-]|$)'

if printf '%s' "$command" | grep -qiE "${start}${word}|${script}|${other}"; then
  echo "Blocked: LarryOS never deletes files. Move the file to the recycling folder instead, or ask the user to delete it (guardrails/deleting.md)." >&2
  exit 2
fi

exit 0
