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
    (?:OVL|RES)\d+(?:_\w+)? | (?:O[0-9]{3}|R[0-9A-F]{4})(?:_\w+)? |
    G[0-9A-F]{4}\w* | P?T(?:A\d+L\d+N\d+|[REW]\d+)_?\w* |
    (?:ZZ|SYSTEM|PO|O|[abvwg]b?)_\w+ |
    (?!IFDEF\b)[UABILMQWVT][0-9A-F]{4} | P[0-9A-F]{4}_[0-9A-F]{4} |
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
    units = layout
    names = list(units)
    link = json.loads((src / "link.json").read_text())
    order = link["order"]
    if len(set(order)) != len(order) or set(d["unit"] for d in units.values()) - set(
        order
    ) - {"DgroImag"}:
        problems.append("Missing or duplicate unit in link order")
    for f in src.glob("*.json"):
        for token in OLD.finditer(f.read_text()):
            counts["old"] += 1
            problems.append(f"{f.name}: placeholder {token[0]}")
    for name, d in units.items():
        if not (src / (name.upper()[:8] + ".EXT")).is_file():
            problems.append(f"Missing imports for {name}")
        for pair in d["porder"] + d["eorder"]:
            if pair and pair[1] not in link["routines"].get(pair[0], {}):
                problems.append(f"{name}: unknown routine {pair}")
        for glob in d["gnames"]:
            if glob not in link["globals"]:
                problems.append(f"{name}: unknown global {glob}")
    extensions = (".PAS", ".ASM", ".CFG", ".DRV", ".INT", ".EXT")
    for path in sorted(src.iterdir()):
        ext = path.suffix
        if ext not in extensions:
            continue
        data = path.read_bytes()
        text = data.decode("cp437")
        asm = ext in (".ASM", ".CFG")
        if not DOS.fullmatch(path.stem):
            problems.append(f"{path.name}: DOS name")
        if ext == ".PAS":
            declared = re.search(r"(?im)^(?:unit|program)\s+(\w+);", text)
            if not declared or declared[1].upper()[:8] != path.stem:
                problems.append(f"{path.name}: unit name")
        if not asm:
            for label in re.findall(r"(?im)^\s*(@+(?:[0-9]\w{3,}|[A-F0-9]{4})):", text):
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
            if (
                OLD.search(token)
                or STACK.fullmatch(token)
                or (token[0].isalpha() and "_" in token)
            ):
                counts["old"] += 1
                problems.append(f"{path.name}: placeholder {token[:60]}")
        n = len(text.splitlines())
        counts[ext] += 1
        if ext != ".CFG":
            counts["lines"] += n
            counts["comments"] += comments
            if not text.startswith("; " if asm else "{ "):
                problems.append(f"{path.name}: missing heading")
        procs = set(
            re.findall(
                r"(?i)\b(?:procedure|function|constructor|destructor)\s+(?:\w+\.)?(\w+)",
                text,
            )
        )
        if ext == ".PAS":
            for name in names:
                if name.upper()[:8] != path.stem:
                    continue
                unit = units[name]
                unknown = set(unit["procs"]) - procs
                if unknown:
                    problems.append(
                        f"{name}: missing declarations {sorted(unknown)[:4]}"
                    )
        views = len(re.findall(r"(?i)\babsolute\b", text))
        shape.append(
            f"{path.name}\t{n}\t{comments}\t{len(procs)}\t{views}\t{sha256(data).hexdigest()}"
        )
    for name in names:
        if not (src / (name.upper()[:8] + ".PAS")).is_file():
            problems.append(f"Missing source for {name}")
    density = 100 * counts["comments"] / counts["lines"]
    if not 2 <= density <= 5:
        problems.append("Comment density outside 2..5 per 100 lines")
    print(
        f"{counts['.PAS']} Pascal, {counts['.ASM']} assembly, {counts['.EXT']} interfaces, {counts['lines']} lines, "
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
