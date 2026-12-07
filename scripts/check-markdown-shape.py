#!/usr/bin/env python3
# check-markdown-shape.py - fail on two mistakes that reach readers unseen.
#
# WHAT: scans Markdown files and reports:
#   1. an unfilled placeholder written as <<UPPER_CASE>>, for example
#      <<SDK_SIZE>>: a value that was meant to be measured and never was;
#   2. a table line directly followed by a line that is neither blank nor a
#      table line: Markdown then renders that line as one more table row.
#      Lines inside fenced code blocks are not checked for 2, and an HTML
#      comment after a table (the generated-table markers) is allowed.
# WHY: both mistakes passed review once. The first published eight empty
#   values; the second swallowed a paragraph into a table.
# USAGE: python3 scripts/check-markdown-shape.py <folder-or-file> [...]
#   (check-language.sh passes languages/<lang>; with no argument the
#   Markdown that git tracks in the published folders is scanned.)
import pathlib
import re
import subprocess
import sys

PLACEHOLDER = re.compile(r"<<[A-Z][A-Z0-9_]*>>")
SKIP_DIRS = {".git", "node_modules", ".verify", "dist", "process"}


def tracked_markdown(paths):
    """Markdown files git tracks under paths."""
    out = subprocess.check_output(["git", "ls-files", "--", *paths], text=True)
    return [pathlib.Path(f) for f in sorted(out.splitlines()) if f.endswith(".md")]


def files(args):
    if not args:
        # Whole checkout: only files git tracks, so vendored packages that
        # are git-ignored (for example Ruby gems) are not scanned.
        yield from tracked_markdown(
            ["README.md", "CHANGELOG.md", "docs", "languages", "i18n"])
        return
    for a in args:
        p = pathlib.Path(a)
        if p.is_file():
            yield p
        elif p.is_dir():
            # Same rule for a folder: tracked files only. An unpacked
            # download ZIP is not a git checkout; there, walk the folder
            # and skip vendor/ (installed packages) and SKIP_DIRS.
            if _in_git(p):
                yield from tracked_markdown([a])
            else:
                for f in sorted(p.rglob("*.md")):
                    if not (SKIP_DIRS | {"vendor"}) & set(f.parts):
                        yield f


def _in_git(p):
    try:
        r = subprocess.run(["git", "-C", str(p), "rev-parse", "--is-inside-work-tree"],
                           capture_output=True, text=True)
    except FileNotFoundError:
        return False
    return r.returncode == 0


def check(path):
    bad = []
    lines = path.read_text(encoding="utf-8").splitlines()
    fenced = False
    for i, line in enumerate(lines):
        if PLACEHOLDER.search(line):
            bad.append(f"{path}:{i + 1}: unfilled placeholder {PLACEHOLDER.search(line).group(0)}")
        if line.lstrip().startswith(("```", "~~~")):
            fenced = not fenced
            continue
        if fenced or not line.startswith("|") or i + 1 >= len(lines):
            continue
        nxt = lines[i + 1]
        if nxt.strip() and not nxt.startswith(("|", "<!--")):
            bad.append(f"{path}:{i + 2}: table line directly followed by text; add a blank line after the table")
    return bad


def main(args):
    bad = [m for f in files(args) for m in check(f)]
    print("\n".join(bad))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
