#!/usr/bin/env python3
"""Pull the SQL out of the course notes into one file per chapter.

The bulk of the SQL for this course lives in ApuntesFBD.md, a chapter-by-chapter
write-up with 163 fenced sql blocks. Most blocks are short — the median is three
lines — so writing one file per block would produce noise. Grouping by chapter
gives six files that read like a workbook.

Every block keeps the heading it sat under, and the exercise number when the
surrounding text has one, so a statement can be traced back to the notes.

Usage:  python3 tools/extract-from-notes.py <ApuntesFBD.md> [out-dir]

@author Ismael Sallami Moreno
"""

import pathlib
import re
import sys
import unicodedata

SOURCE = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "notes/ApuntesFBD.md")
OUT_DIR = pathlib.Path(sys.argv[2] if len(sys.argv) > 2 else "src/exercises")

FENCE = re.compile(r"^```(\w*)\s*$")
HEADING = re.compile(r"^(#{2,4})\s+(.+?)\s*$")
EXERCISE = re.compile(r"Ejercicio\s+([\d.]+)", re.IGNORECASE)

# Some blocks document the grammar rather than run: "UPDATE t SET a = v [WHERE
# <cond>];". Square-bracket optionals, angle placeholders and ellipses give them
# away. They are written out commented, so the file still parses as SQL.
SYNTAX_NOTATION = re.compile(r"^\s*\[|\[\s*,|<[a-zA-Zá-ú_ ]+>|\.\.\.", re.MULTILINE)


def is_syntax_notation(code: str) -> bool:
    return bool(SYNTAX_NOTATION.search(code))


# The chapter titles are long and in Spanish; the file names are neither.
CHAPTER_NAMES = {
    1: "chapter-1-schema-definition",
    2: "chapter-2-data-maintenance",
    3: "chapter-3-queries",
    4: "chapter-4-views",
    5: "chapter-5-catalogue-and-privileges",
    6: "chapter-6-internal-level",
}


def slug(text: str) -> str:
    normalised = unicodedata.normalize("NFKD", text).encode("ascii", "ignore").decode()
    if m := re.match(r"^\s*Cap\w*\s+(\d+)", normalised):
        number = int(m.group(1))
        if number in CHAPTER_NAMES:
            return CHAPTER_NAMES[number]
    slugged = re.sub(r"[^a-zA-Z0-9]+", "-", normalised).strip("-").lower()
    return slugged[:52] or "misc"


def main() -> int:
    if not SOURCE.exists():
        print(f"not found: {SOURCE}")
        return 1

    lines = SOURCE.read_text(encoding="utf-8").splitlines()
    chapters: dict[str, list[str]] = {}
    order: list[str] = []

    chapter = "misc"
    subheading = ""
    exercise = ""
    in_front_matter = False
    i = 0

    while i < len(lines):
        line = lines[i]

        # The YAML front matter is full of '#' comments that are not headings.
        if line.strip() == "---" and i == 0:
            in_front_matter = True
            i += 1
            continue
        if in_front_matter:
            if line.strip() == "---":
                in_front_matter = False
            i += 1
            continue

        if m := HEADING.match(line):
            level, title = len(m.group(1)), m.group(2)
            if level == 2:
                chapter, subheading, exercise = slug(title), "", ""
                if chapter not in chapters:
                    chapters[chapter] = [f"-- {title}\n-- Extracted from {SOURCE.name}\n"]
                    order.append(chapter)
            else:
                subheading = title
                exercise = m.group(1) and (em := EXERCISE.search(title)) and em.group(1) or ""

        elif em := EXERCISE.search(line):
            # Statements often sit in plain prose just above the block.
            exercise = em.group(1)

        elif (m := FENCE.match(line)) and m.group(1).lower() == "sql":
            body, i = [], i + 1
            while i < len(lines) and not FENCE.match(lines[i]):
                body.append(lines[i])
                i += 1
            if code := "\n".join(body).strip("\n"):
                label = f"Exercise {exercise}" if exercise else subheading or "Example"
                if is_syntax_notation(code):
                    commented = "\n".join(f"-- {ln}" if ln else "--" for ln in code.splitlines())
                    entry = f"-- {label} — syntax, not runnable\n{commented}"
                else:
                    entry = f"-- {label}\n{code}"
                chapters.setdefault(chapter, []).append(entry)
        i += 1

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    written = 0
    for name in order:
        blocks = chapters[name]
        if len(blocks) < 2:          # heading only, no SQL under it
            continue
        (OUT_DIR / f"{name}.sql").write_text("\n\n".join(blocks) + "\n", encoding="utf-8")
        print(f"{name}.sql: {len(blocks) - 1} blocks")
        written += 1

    print(f"total: {written} file(s) written under {OUT_DIR}/")
    return 0


if __name__ == "__main__":
    sys.exit(main())
