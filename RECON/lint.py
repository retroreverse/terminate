"""Audit BP7 identifiers, comments, source shape and named build inputs."""

import json
import re
import sys
from argparse import ArgumentParser
from collections import Counter
from pathlib import Path

from humanize import ASM_TOKEN, BANNED, TOKEN

ROOT = Path(__file__).resolve().parents[1]
OLD = re.compile(r"""(?ix)\b(?:
    [UABILMQWVT][0-9A-F]{4} | P[0-9A-F]{4}_[0-9A-F]{4} |
    [GVLMNW]_[0-9A-F]{3,}\w* | [RQWYV]\w*_[0-9A-F]+\w* |
    (?-i:[a-z]{1,3}[LM][0-9][0-9A-F]*) | A\d+ | P[0-9][0-9A-F]? |
    [a-z_]+\d*_[a-f0-9]+(?:_\w+)?
)\b""")
STACK = re.compile(r"(?:z?[a-z]{1,2}|uu)[LMP][A-F]{1,4}")
DOS = re.compile("[A-Z][A-Z0-9]{0,7}")


def audit(src):
    problems = []
    counts = Counter()
    shape = ["source\tlines\tcomments\troutines\tabsolute_views\tsha256"]
    from hashlib import sha256

    layout = json.loads((src / "manifest.json").read_text())
    names = [unit["name"] for unit in layout["units"]]
    order = layout["link_order"]
    if len(set(names)) != len(names) or set(names) - set(order):
        problems.append("Missing or duplicate unit in manifest")
    if OLD.search(json.dumps(layout)):
        problems.append("Old symbol in manifest")
    for path in sorted(src.iterdir()):
        ext = path.suffix
        if ext not in (".PAS", ".ASM", ".CFG"):
            continue
        data = path.read_bytes()
        text = data.decode("cp437")
        asm = ext != ".PAS"
        if not DOS.fullmatch(path.stem):
            problems.append(f"{path.name}: DOS name")
        if ext == ".PAS":
            declared = re.search(r"(?im)^(?:unit|program)\s+(\w+);", text)
            if not declared or declared[1].upper() != path.stem:
                problems.append(f"{path.name}: unit name")
        if not asm:
            for label in re.findall(r"(?im)^\s*(@[0-9]\w{3,}):", text):
                counts["old"] += 1
                problems.append(f"{path.name}: inline label {label}")
        comments = 0
        for m in (ASM_TOKEN if asm else TOKEN).finditer(text):
            token = m[0]
            if token.startswith(("'", "$")):
                continue
            if token.startswith((";", "{", "(*")) and not token.startswith("{$"):
                comments += 1
                if BANNED.search(token):
                    counts["banned"] += 1
                    problems.append(f"{path.name}: banned comment {token[:65]}")
            if OLD.search(token) or STACK.fullmatch(token):
                counts["old"] += 1
                problems.append(f"{path.name}: placeholder {token[:60]}")
        n = len(text.splitlines())
        counts[ext] += 1
        if ext in (".PAS", ".ASM"):
            counts["lines"] += n
            counts["comments"] += comments
            if not text.startswith("; " if asm else "{ "):
                problems.append(f"{path.name}: missing heading")
        procs = set(
            re.findall(r"(?im)^\s*(?:\{\$F[-+]\})?(?:procedure|function)\s+(\w+)", text)
        )
        if not asm:
            unit = next(
                (u for u in layout["units"] if u["name"].upper() == path.stem), None
            )
            if unit and "routines" in unit and not set(unit["routines"]) <= procs:
                problems.append(f"{path.name}: unknown routine in manifest")
        views = len(re.findall(r"(?i)\babsolute\b", text))
        shape.append(
            f"{path.name}\t{n}\t{comments}\t{len(procs)}\t{views}\t{sha256(data).hexdigest()}"
        )
    for name in names:
        if not (src / (name.upper() + ".PAS")).is_file():
            problems.append(f"Missing source for {name}")
    density = 100 * counts["comments"] / counts["lines"]
    if not 2 <= density <= 5:
        problems.append("Comment density outside 2..5 per 100 lines")
    print(
        f"{counts['.PAS']} Pascal, {counts['.ASM']} assembly, {counts['lines']} lines, "
        f"{counts['comments']} comments ({density:.2f}/100), "
        f"{counts['old']} placeholders, {counts['banned']} banned comments"
    )
    return problems, "\n".join(shape) + "\n"


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("tree", type=Path, nargs="?", default=ROOT)
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()
    problems, shape = audit(args.tree / "src")
    path = args.tree / "RECON/SHAPE.TSV"
    if args.record and not problems:
        path.write_text(shape)
    elif not path.exists() or shape != path.read_text():
        problems.append("Source inventory differs from RECON/SHAPE.TSV")
    for problem in list(dict.fromkeys(problems))[:30]:
        print(problem)
    return int(bool(problems))


if __name__ == "__main__":
    sys.exit(main())
