#!/usr/bin/env python3
# check-platform-notes.py - fail when a Linux or Windows row of a README's
# "Platform notes" table is not something a student can follow.
#
# WHAT: for each languages/<lang>/<category>/README.md, finds the rows of the
#   Platform notes table that start with "Linux" or "Windows" and checks the
#   Notes cell:
#     1. it names an install route: a command in backticks that starts with a
#        package manager or download tool (apt, apt-get, winget, pacman, brew,
#        pip, npm, curl, sudo, dnf), or an https:// link, or a citation [n];
#     2. a row that is not verified also gives the run command (a `run.sh`
#        in backticks), so a reader knows what to type after the install;
#     3. it is not only "not run" / "not tested" / "not available" style text.
#     4. it starts with a letter, digit or backtick: a note that starts with
#        punctuation or a space is the left-over of a cut sentence.
#   A row marked "not available" (the platform cannot run the program) is
#   exempt from 1 and 2 but must say why (at least 3 words).
# WHY: a bare "not run" row tells a student nothing; the standard is in
#   docs/contributing/style-guide.md ("Platform notes rows").
# USAGE: python3 scripts/check-platform-notes.py <lang> [<lang> ...]
#   (called by scripts/check-language.sh)
import pathlib
import re
import sys

PM = r"(?:apt|apt-get|winget|pacman|brew|pip|pip3|npm|curl|sudo|dnf|choco|scoop|py|gem|cargo|dotnet)"
INSTALL = re.compile(r"`[^`]*\b" + PM + r"\b[^`]*`|https://|\[\d+\]")
RUN = re.compile(r"`[^`]*run\.sh[^`]*`")
BARE = re.compile(r"^\W*(?:not run|not tested|untested|not verified|same steps?;? not run)\W*$", re.I)


def rows(text):
    m = re.search(r"^## Platform notes\n(.*?)(?=^## )", text, re.S | re.M)
    if not m:
        return None
    out = []
    for line in m.group(1).splitlines():
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) >= 3 and re.match(r"(Linux|Windows)", cells[0]):
            out.append((cells[0], cells[1], " | ".join(cells[2:])))
    return out


def main(langs):
    bad = 0
    for lang in langs:
        for readme in sorted(pathlib.Path("languages", lang).glob("*/README.md")):
            rs = rows(readme.read_text(encoding="utf-8"))
            if rs is None:
                continue
            if any(l.startswith("| any ") for l in readme.read_text(encoding="utf-8").splitlines()):
                continue  # text-only folder (CLRS pseudocode): nothing to run
            names = {r[0].split()[0] for r in rs}
            for need in ("Linux", "Windows"):
                if need not in names:
                    print(f"{readme}: no {need} row in Platform notes"); bad += 1
            for plat, status, notes in rs:
                why = []
                if not re.match(r"(?:<!--.*?-->)?[\w`\[(]", notes):
                    why.append("note starts with punctuation or whitespace; write a complete sentence")
                if "❌" in status:
                    if len(notes.split()) < 3:
                        why.append("say why the platform is not available")
                else:
                    if BARE.match(notes) or not INSTALL.search(notes):
                        why.append("no install command, link or citation")
                    if "✅" not in status and not RUN.search(notes):
                        why.append("no run command (`./run.sh`)")
                for w in why:
                    print(f"{readme}: {plat}: {w}"); bad += 1
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
