"""Build correspondence tables from the four read-only source trees and clean images.

Pass a directory containing 142/COMBINED.BIN, 150/TERMINAT.EXE,
300/TERMINAT.EXE and 500/TERMINAT.EXE. The first file joins the
unpacked 1.41 resident image to its FBOV stream.
"""

import argparse
import csv
import re
import struct
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from hashlib import blake2b
from itertools import combinations
from pathlib import Path

import iced_x86 as x86

VERSIONS = ("142", "150", "300", "500")
RECON = Path(__file__).resolve().parent
TERMINALS = RECON.parent.parent
HEAD = re.compile(
    r"(?im)^\s*(procedure|function)\s+((?:P[0-9a-f]{4}|OVL\d+|RES\d+|O\d{3}|R[0-9a-f]{4})_([0-9a-f]{4}))\b"
)
LITERAL = re.compile(r"'(?:[^'\r\n]|'')*'")
COMMENT = re.compile(r"\{[^}]*\}|\(\*.*?\*\)", re.S)
SKIP = {"ReleaseU", "KeyTables", "FileLock"}
FRAME = {"pushbp", "movbp,sp", "popbp", "leave"}
WORDS = set(
    """
abort address answer append archive ascii attribute baud block buffer capture
carrier char checksum clear clock close code color colour command connect
convert copy country cursor data delay dial digits directory disk display
download draw ems entry error escape event file find flow font frame handler
hangup header help history host init input insert io irq key keyboard line
list load log macro mail menu memory message modem mouse move name number
open output packet parse path pause phone port print prompt protocol queue
read receive record redraw remove reply reset return ring row run save scan
screen scroll search select send serial session setup shell signal size sort
sound start state status stop string swap sync table terminal test text time
timer tone transfer transmit uart update upload user video wait window write
""".split()
)
ACTION = {
    "assign": "Set",
    "blockread": "Read",
    "blockwrite": "Write",
    "chdir": "Change",
    "close": "Close",
    "erase": "Remove",
    "fillchar": "Clear",
    "findfirst": "Find",
    "findnext": "FindNext",
    "getdate": "ReadDate",
    "gettime": "ReadTime",
    "halt": "Exit",
    "read": "Read",
    "readln": "Read",
    "rename": "Rename",
    "reset": "Open",
    "rewrite": "Create",
    "seek": "Seek",
    "upcase": "Uppercase",
    "write": "Write",
    "writeln": "Write",
}
PROC_OVERRIDES = {
    ("142", "P000F_001F"): "ShellInDirectory",
    ("142", "P000F_00CD"): "ReportSwapProgress",
    ("142", "P000F_0315"): "RunExternalProgram",
    ("142", "P000F_0CB4"): "RunTerminate",
    ("150", "P000F_001F"): "ShellInDirectory",
    ("150", "P000F_00CD"): "ReportSwapProgress",
    ("150", "P000F_0315"): "RunExternalProgram",
    ("150", "P000F_0D79"): "RunTerminate",
}


@dataclass
class Routine:
    version: str
    unit: str
    symbol: str
    start: int
    kind: str
    words: tuple
    strings: tuple
    calls: tuple
    signature: bytes = b""
    ops: Counter = field(default_factory=Counter)
    length: int = 0


@dataclass
class Unit:
    version: str
    symbol: str
    segment: int | None = None
    size: int = 0
    role: str = ""
    routines: list = field(default_factory=list)


def tables(version):
    tree = TERMINALS / f"terminate-{version}"
    units = {}
    for line in (tree / "HANDOFF.md").read_text().splitlines():
        cells = [cell.strip() for cell in line.strip("|").split("|")]
        if len(cells) < 6:
            continue
        name = cells[0]
        if version in ("142", "150") and re.fullmatch(r"U[0-9A-F]{4}", name):
            seg, size = int(name[1:], 16), cells[2]
        elif version == "300" and re.fullmatch(
            r"RES\d+|OVL\d+|TERMINAT|SYSTEM|DOS|OVERLAY", name
        ):
            seg, size = int(cells[1], 16), cells[2]
        elif version == "500" and re.fullmatch(r"O\d{3}", name):
            seg, size = int(cells[1], 16), cells[2]
        elif version == "500" and re.fullmatch(r"R[0-9A-F]{4}", name):
            seg, size = int(name[1:], 16), cells[1]
        else:
            continue
        units[name] = Unit(version, name, seg, int(size.replace(",", "")), cells[-1])
    paths = defaultdict(list)
    for path in (tree / "src").rglob("*.PAS"):
        stem = path.stem.split(".")[0]
        if stem in units or path.parent.name in ("src", "common", "library"):
            paths[stem].append(path)
            units.setdefault(stem, Unit(version, stem))
    return units, paths


def image(path):
    data = path.read_bytes()
    _, last, pages, _, header = struct.unpack_from("<5H", data)
    end = pages * 512 - ((512 - last) if last else 0)
    resident = data[header * 16 : end]
    overlays = {}
    for pos in range(0, len(resident) - 32, 16):
        if resident[pos : pos + 2] != b"\xcd\x3f" or any(resident[pos + 18 : pos + 32]):
            continue
        off, size, fix, entries = struct.unpack_from("<IHHH", resident, pos + 4)
        if off >= 8 and size and entries and end + off + size + fix <= len(data):
            overlays[pos // 16] = data[end + off : end + off + size]
    return resident, overlays


def fingerprints(routine, code):
    decoder = x86.Decoder(16, code, ip=routine.start)
    formatter = x86.Formatter(x86.FormatterSyntax.INTEL)
    masked = bytearray()
    ops = []
    for instruction in decoder:
        if instruction.is_invalid:
            break
        start = instruction.ip - routine.start
        octets = bytearray(code[start : start + instruction.len])
        offsets = decoder.get_constant_offsets(instruction)
        for offset, size in (
            (offsets.displacement_offset, offsets.displacement_size),
            (offsets.immediate_offset, offsets.immediate_size),
        ):
            if size >= 2:
                octets[offset : offset + size] = bytes(size)
        masked.extend(octets)
        mnemonic = formatter.format_mnemonic(instruction)
        formatted = formatter.format(instruction).replace(" ", "")
        if mnemonic == "enter" or formatted in FRAME:
            continue
        if mnemonic in ("retn", "retf", "ret"):
            mnemonic = "ret"
        ops.append(mnemonic)
    routine.length = len(ops)
    if len(ops) >= 6:
        routine.signature = blake2b(masked, digest_size=12).digest()
        routine.ops = Counter(zip(ops, ops[1:], ops[2:]))


def read_routines(unit, paths, code):
    definitions = {}
    for path in sorted(paths):
        source = path.read_bytes().decode("cp437")
        search = COMMENT.sub("", source)
        headers = list(HEAD.finditer(search))
        for head, end in zip(headers, [m.start() for m in headers[1:]] + [len(search)]):
            kind, symbol, offset = head.groups()
            symbol = symbol.upper()
            body = search[head.end() : end]
            if symbol not in definitions or len(body) > len(definitions[symbol][1]):
                definitions[symbol] = (int(offset, 16), body, kind.lower())
    for symbol, (offset, body, kind) in sorted(
        definitions.items(), key=lambda item: item[1][0]
    ):
        strings = tuple(
            sorted(
                {
                    literal.lower()
                    for literal in LITERAL.findall(body)
                    if len(literal) > 6
                }
            )
        )
        tokens = LITERAL.sub("", body)
        identifiers = re.findall(r"\b[a-zA-Z][\w]*\b", tokens)
        calls = tuple(
            token.upper()
            for token in identifiers
            if re.fullmatch(
                r"(?:P[0-9a-f]{4}|OVL\d+|RES\d+|O\d{3}|R[0-9a-f]{4})_[0-9a-f]{4}",
                token,
                re.I,
            )
            and token.upper() != symbol
        )
        words = tuple(
            word
            for word in re.findall(r"[a-z]+", " ".join(strings).lower())
            if word in WORDS
        )
        words += tuple(word.lower() for word in identifiers if word.lower() in ACTION)
        unit.routines.append(
            Routine(
                unit.version, unit.symbol, symbol, offset, kind, words, strings, calls
            )
        )
    for routine, end in zip(
        unit.routines, [r.start for r in unit.routines[1:]] + [len(code)]
    ):
        if 0 <= routine.start < end <= len(code):
            fingerprints(routine, code[routine.start : end])


def write_tsv(name, headings, rows):
    proposals = RECON.parent / "build" / "proposals"
    proposals.mkdir(exist_ok=True, parents=True)
    with (proposals / name).open("w", newline="") as output:
        writer = csv.writer(output, delimiter="\t", lineterminator="\n")
        writer.writerow(headings)
        writer.writerows(rows)


def index_groups(groups):
    return {
        (v, value): name for name, group in groups.items() for v, value in group.items()
    }


def add_units(versions, groups):
    signatures = defaultdict(lambda: defaultdict(set))
    for version, units in versions.items():
        for unit in units.values():
            for routine in unit.routines:
                if routine.signature and routine.length >= 12:
                    signatures[routine.signature][version].add(unit.symbol)
    votes = Counter()
    for refs in signatures.values():
        for (a, aus), (b, bus) in combinations(refs.items(), 2):
            if len(aus) == len(bus) == 1:
                votes[(a, next(iter(aus))), (b, next(iter(bus)))] += 1
    membership = index_groups(groups)
    for (left, right), hits in votes.most_common():
        if hits < 4:
            break
        an = membership.get(left)
        bn = membership.get(right)
        if bool(an) == bool(bn):
            continue
        name = an or bn
        version, symbol = right if an else left
        if version not in groups[name]:
            groups[name][version] = symbol
            membership[version, symbol] = name
    for version, units in versions.items():
        for symbol, unit in units.items():
            if (version, symbol) in membership:
                continue
            strongest = votes.most_common()
            for (left, right), hits in strongest:
                if hits < 3:
                    break
                other = (
                    right
                    if left == (version, symbol)
                    else left
                    if right == (version, symbol)
                    else None
                )
                name = membership.get(other)
                if name and version not in groups[name]:
                    groups[name][version] = symbol
                    membership[version, symbol] = name
                    break
            if (version, symbol) in membership:
                continue
            basis = re.findall(r"[A-Za-z]+", unit.role)
            basis = [
                word
                for word in basis
                if word.lower() not in ("a", "an", "the", "and", "in", "with")
            ]
            if not basis:
                basis = [
                    word
                    for word, _ in Counter(
                        w for r in unit.routines for w in r.words if w in WORDS
                    ).most_common(2)
                ]
            stem = "".join(word.title()[:4] for word in basis[:2]) or "DosUtil"
            candidate = stem[:8]
            suffix = 1
            while candidate.upper() in {value.upper() for value in groups}:
                suffix += 1
                candidate = stem[: 8 - len(str(suffix))] + str(suffix)
            groups[candidate] = {version: symbol}
            membership[version, symbol] = candidate
    return membership


def jaccard(left, right):
    if not left or not right:
        return 0
    return sum((left & right).values()) / sum((left | right).values())


def call_unit(symbol):
    return "U" + symbol[1:5] if symbol.startswith("P") else symbol.rsplit("_", 1)[0]


def match_routines(buckets, membership):
    pair_scores = []
    for (a, left), (b, right) in combinations(buckets.items(), 2):
        for l in left:
            for r in right:
                if l.signature and l.signature == r.signature:
                    pair_scores.append((1.0, l, r, "normalized-opcodes"))
                    continue
                if (
                    min(l.length, r.length) < 12
                    or abs(l.length - r.length) > max(l.length, r.length) * 0.38
                ):
                    continue
                code = jaccard(l.ops, r.ops)
                if code < 0.55:
                    continue
                text = bool(set(l.strings) & set(r.strings))
                calls_l = Counter(membership.get((a, call_unit(c))) for c in l.calls)
                calls_r = Counter(membership.get((b, call_unit(c))) for c in r.calls)
                calls_l.pop(None, None)
                calls_r.pop(None, None)
                calls = jaccard(calls_l, calls_r)
                score = 0.8 * code + 0.12 * text + 0.08 * calls
                if score >= 0.64:
                    pair_scores.append((score, l, r, "opcode-shape+strings/calls"))
    lookup = {
        (r.version, r.symbol): [(r,), set()]
        for routines in buckets.values()
        for r in routines
    }
    for score, l, r, basis in sorted(
        pair_scores, key=lambda x: (-x[0], x[1].start, x[2].start)
    ):
        lk, rk = (l.version, l.symbol), (r.version, r.symbol)
        left, right = lookup[lk], lookup[rk]
        if left is right or {p.version for p in left[0]} & {
            p.version for p in right[0]
        }:
            continue
        joined = [left[0] + right[0], left[1] | right[1] | {basis}]
        for routine in joined[0]:
            lookup[routine.version, routine.symbol] = joined
    seen = set()
    for routines, evidence in lookup.values():
        key = tuple((r.version, r.symbol) for r in routines)
        if key not in seen:
            seen.add(key)
            yield routines, ", ".join(sorted(evidence)) or "single-version"


def routine_name(unit, routines):
    for routine in routines:
        override = PROC_OVERRIDES.get((routine.version, routine.symbol))
        if override:
            return override
    words = Counter(word for routine in routines for word in routine.words)
    action = next(
        (ACTION[word] for word, _ in words.most_common() if word in ACTION), ""
    )
    noun = next((word.title() for word, _ in words.most_common() if word in WORDS), "")
    if not action:
        action = "Get" if routines[0].kind == "function" else "Update"
    return action + (noun or unit)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("images", type=Path)
    args = parser.parse_args()
    with (RECON / "UNIT_NAMES.TSV").open() as source:
        groups = {
            row["name"]: {
                v: row[f"{v[0]}.{v[1:]}"] for v in VERSIONS if row[f"{v[0]}.{v[1:]}"]
            }
            for row in csv.DictReader(source, delimiter="\t")
        }
    versions = {}
    initial = index_groups(groups)
    for version in VERSIONS:
        units, paths = tables(version)
        versions[version] = units
        resident, overlays = image(
            args.images
            / version
            / ("COMBINED.BIN" if version == "142" else "TERMINAT.EXE")
        )
        for unit in units.values():
            if initial.get((version, unit.symbol)) in SKIP or unit.segment is None:
                continue
            base = unit.segment * 16
            code = overlays.get(unit.segment, resident[base : base + unit.size])
            read_routines(unit, paths[unit.symbol], code)
    units = add_units(versions, groups)
    headings = ["1.41", "1.50", "3.00", "5.00"]
    write_tsv(
        "UNIT_MAP.TSV",
        ["unit", *headings, "role"],
        (
            (
                name,
                *(members.get(v, "") for v in VERSIONS),
                next(
                    (
                        versions[v][members[v]].role
                        for v in reversed(VERSIONS)
                        if v in members
                        and members[v] in versions[v]
                        and versions[v][members[v]].role
                    ),
                    "",
                ),
            )
            for name, members in sorted(groups.items())
        ),
    )
    routine_rows = []
    reserved = {name.lower() for name in groups}
    with (RECON / "APRO_NAMES.TSV").open() as source:
        library_names = {
            row["symbol"]: row["pascal"]
            for row in csv.DictReader(source, delimiter="\t")
        }
    for name, members in sorted(groups.items()):
        buckets = {
            v: versions[v][members[v]].routines
            for v in VERSIONS
            if v in members and members[v] in versions[v]
        }
        for routines, evidence in match_routines(buckets, units):
            library_name = next(
                (
                    library_names[r.symbol]
                    for r in routines
                    if r.version == "150" and r.symbol in library_names
                ),
                None,
            )
            base = library_name or routine_name(name, routines)
            if library_name:
                evidence = "Async Professional; " + evidence
            candidate = base
            suffix = 1
            if candidate.lower() in reserved:
                candidate = name + base
            while candidate.lower() in reserved:
                suffix += 1
                candidate = name + base + str(suffix)
            reserved.add(candidate.lower())
            symbols = {r.version: r.symbol for r in routines}
            routine_rows.append(
                (name, candidate, *(symbols.get(v, "") for v in VERSIONS), evidence)
            )
    write_tsv("PROC_MATCH.TSV", ["unit", "pascal", *headings, "evidence"], routine_rows)


if __name__ == "__main__":
    main()
