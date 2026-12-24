"""Fail if any private word appears anywhere in this repository's git history.

The words come from the environment variable PRIVATE_MARKERS, one regular expression per
line. Lines starting with '#' are comments. A line starting with 'cs:' is matched with
case; all other lines ignore case. A line starting with 'allow:' is an exact text that is
removed before matching, for a known-good text that contains a listed word. The list is a
repository secret, so it is never public.

Output never shows a word or the line it was found in, because the log of a public
repository is public. It shows only where to look and the number of the list entry.
"""

import os
import re
import subprocess
import sys

HEADER = "(commit message or author)"


def load_markers(text):
    markers, allowed = [], []
    for number, raw in enumerate(text.splitlines(), start=1):
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        if line.startswith("allow:"):
            allowed.append(line[6:])
        elif line.startswith("cs:"):
            markers.append((number, re.compile(line[3:])))
        else:
            markers.append((number, re.compile(line, re.IGNORECASE)))
    return markers, allowed


def history():
    """Every commit's authors, message and full diff, as text."""
    out = subprocess.run(
        ["git", "log", "--all", "--patch", "--no-color", "--no-ext-diff", "--text",
         "--format=@@COMMIT %H%nauthor %an <%ae>%ncommitter %cn <%ce>%n%B"],
        capture_output=True, check=True,
    )
    return out.stdout.decode("utf-8", errors="replace")


def main():
    markers, allowed = load_markers(os.environ.get("PRIVATE_MARKERS", ""))
    if not markers:
        print("No private word list is set (PRIVATE_MARKERS). Skipped.")
        return 0

    hits = []
    commit, path = "?", HEADER
    for line in history().splitlines():
        if line.startswith("@@COMMIT "):
            commit, path = line.split()[1][:12], HEADER
            continue
        if line.startswith("diff --git ") and " b/" in line:
            path = line.split(" b/", 1)[1]
        elif line.startswith("+++ b/"):
            path = line[6:]
        for text in allowed:
            line = line.replace(text, "")
        for number, pattern in markers:
            if pattern.search(line):
                withheld = path != HEADER and any(p.search(path) for _, p in markers)
                shown = "(path withheld)" if withheld else path
                hits.append(f"commit {commit} {shown}: matches list entry {number}")

    if hits:
        print("Private words found. Remove them from history before this repository goes public:")
        for hit in sorted(set(hits)):
            print("  " + hit)
        return 1
    print(f"Checked the whole history against {len(markers)} private words. Nothing found.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
