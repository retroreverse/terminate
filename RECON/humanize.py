"""Translate the existing 1.41, 1.50 and 1.51 compiler inputs to the shared vocabulary."""

import argparse
import csv
import json
import os
import re
from collections import Counter
from pathlib import Path

import style

RECON = Path(__file__).resolve().parent
TERMINALS = Path(os.environ.get("TERMINATE_SOURCES", RECON.parent.parent))
ASM_NAMES = {
    "A00DB": "ExecSwap",
    "A056B": "UartIsr",
    "A0A13": "CpuType",
    "A0A3C": "StrCase",
    "A0AF7": "MouseA",
    "A0E58": "CrtA",
    "CC4CPU": "CpuType",
    "U0702A": "VideoA",
    "U0528A": "VideoA",
}
OLD_ROUTINE = re.compile(r"P[0-9A-F]{4}_[0-9A-F]{4}", re.I)
TOKEN = re.compile(
    r"'(?:[^'\r\n]|'')*'|\{[^}]*\}|\(\*.*?\*\)|\$[0-9a-f]+|\b[0-9][0-9a-f]*h\b|"
    r"[a-z_][a-z_0-9]*",
    re.I | re.S,
)
ASM_TOKEN = re.compile(
    r";[^\r\n]*|'(?:[^'\r\n]|'')*'|\b[0-9][0-9a-f]*h\b|[a-z_][a-z_0-9]*", re.I
)
OLD_ASM = re.compile(r"(?:L|D|G|B|W|Q|T|V|P)[0-9A-F]{4}(?:_[0-9A-F]+)?", re.I)
OLD_GLOBAL = {
    "1.41": re.compile(r"m[\dA-F]{4}", re.I),
    "1.50": re.compile(r"[GV]_[\dA-F]{4}\w*", re.I),
    "1.51": re.compile(r"[GV]_[\dA-F]{4}\w*", re.I),
}
BANNED = re.compile(
    r"[\da-f]{4}:[\da-f]{4}|\bwas\s+\w+|\b(?:original|match|byte|exact|reconstruct\w*|"
    r"decomp\w*|preserve|intentional|do not|rule\s+\d+|IDA|Ghidra|Capstone)\b|"
    r"\bNOTE:|\(sic\)|[`\u2190-\u21ff\u2014]",
    re.I,
)
SEMANTIC = {
    "TermMain": "The terminal session and the DOS shell.",
    "TermCnst": "Default settings and shared tables.",
    "TermVars": "Shared state for the terminal and communications drivers.",
    "TTypes": "Types shared by the terminal units.",
    "ApZmodem": "Zmodem file transmission and reception.",
    "ApKermit": "Kermit packet handling and file transfers.",
    "ApYmodem": "Ymodem batch file transfers.",
    "ApXmodem": "Xmodem block transfers.",
    "ApAscii": "ASCII file transfers.",
    "ApAbsPcl": "Common file transfer state and callbacks.",
    "ApUart": "Interrupt-driven serial communications.",
    "ApCom": "Communications port services.",
    "ApFossil": "FOSSIL communications services.",
    "ApInt14": "BIOS serial communications services.",
    "ApDigi14": "Digi serial communications services.",
    "ApTimer": "Communications timers.",
    "ApPort": "Communications driver dispatch.",
    "ApMisc": "Communications support routines.",
    "PhoneBk": "Phonebook records and selection.",
    "Dialer": "Dialling and connection status.",
    "HostMode": "Host sessions and remote commands.",
    "ExecSwap": "Shell execution with memory swapping.",
    "OpCrt": "Text display, keyboard and screen windows.",
    "ReleaseU": "Release overlay interface.",
}
TYPE_SUFFIX = {
    "byte": "Value",
    "word": "Word",
    "integer": "Index",
    "longint": "Count",
    "boolean": "Flag",
    "char": "Ch",
    "pointer": "Ptr",
    "string": "Text",
    "text": "File",
    "real": "Rate",
    "array": "Buffer",
    "record": "Rec",
}
GLOBAL_NAMES = {
    "1.41": {
        "M33D8": "SwapBytes",
        "M33DC": "ShellEntry",
        "M33E0": "ShellExit",
        "M6C3C": "SwapMode",
        "M6C3D": "SwapFlags",
        "M000A": "HelpFileNames",
    },
    "1.50": {
        "V_17C0": "SwapBytes",
        "V_17C4B": "SwapToEms",
        "V_17C5B": "SwapToDisk",
        "V_17C6B": "SwapToXms",
        "V_59BEB": "SwapMode",
        "V_B4D0S79": "ShellDirectory",
    },
    "1.51": {},
}


OVERRIDES = {
    "1.41": {
        "M1A5E": "SwapSize",
        "M1A62": "SwapToEms",
        "M1A63": "SwapToDisk",
        "M1A64": "SwapToXms",
        "MC32E": "ShellDirectory",
        "M56FA": "ScreenCols",
        "M56FC": "ScreenRows",
        "P0961_0175": "ChangeDirectory",
        "P0512_35AE": "ShowErrorMessage",
    },
    "1.50": {
        "P000F_0D79": "RunTerminate",
        "P0CEE_0175": "ChangeDirectory",
        "P06D6_2D90": "ShowErrorMessage",
    },
    "1.51": {},
}

for v, prefix, start in (("1.41", "M", 0x3F96), ("1.50", "V_", 0x3D76), ("1.51", "V_", 0x3CA2)):
    for offset, label in zip(
        (0, 8, 60, 112, 164, 216, 226),
        (
            "ReleaseInfo",
            "ReleaseLineOne",
            "ReleaseLineTwo",
            "ReleaseLineThree",
            "ReleaseLineFour",
            "ReleaseId",
            "ReleaseDate",
        ),
    ):
        suffix = (
            {
                0: "S6",
                8: "S50",
                60: "S50",
                112: "S50",
                164: "S50",
                216: "S8",
                226: "S9",
            }[offset]
            if v in ("1.50", "1.51")
            else ""
        )
        GLOBAL_NAMES[v][prefix + f"{start + offset:04X}" + suffix] = label


def clean_tables(text, version):
    # The first seven Pascal strings are the public distribution data.
    # Keep the compiler responsible for every literal and all relocations.
    if version == "1.51":
        def fmt_lit(m):
            rhs = m.group(1)
            raw = bytearray()
            for tok in re.finditer(r"#(\d+)|'((?:[^']|'')*)'", rhs):
                if tok.group(1):
                    raw.append(int(tok.group(1)))
                else:
                    raw.extend(tok.group(2).replace("''", "'").encode("cp437"))
            return ":=" + "+\r\n    ".join(
                "".join("#" + str(b) for b in raw[i : i + 22])
                for i in range(0, len(raw), 22)
            ) + ";"
        return re.sub(r"(?m):=(.*?);", fmt_lit, text, count=7)
    import sys

    sys.path.insert(0, str(RECON.parent / "tools"))
    import release

    data = release.reference(version, RECON.parent / "build/installer")
    pos = {"1.41": 714850, "1.50": 1051031}[version]
    strings = []
    for length in (6, 50, 50, 50, 50, 8, 9):
        assert data[pos] == length
        buf = data[pos + 1 : pos + length + 1]
        strings.append(
            "+\r\n    ".join(
                "".join("#" + str(b) for b in buf[i : i + 22])
                for i in range(0, length, 22)
            )
        )
        pos += 1 + length
    return re.sub(r"(?m):=.*?;", lambda m: ":=" + strings.pop(0) + ";", text, count=7)


def read_tsv(filename):
    with (RECON / filename).open() as source:
        return list(csv.DictReader(source, delimiter="\t"))


def pascal_names(version):
    unit_names = {
        row[version].upper(): row["unit"]
        for row in read_tsv("UNIT_MAP.TSV")
        if row[version]
    }
    names = dict(unit_names)
    for row in read_tsv("PROC_MATCH.TSV"):
        if row[version]:
            names[row[version].upper()] = row["pascal"]
    names.update(OVERRIDES[version])
    names.update(
        {
            k: v
            for k, v in ASM_NAMES.items()
            if (
                TERMINALS
                / ("terminate-" + ("142" if version == "1.41" else version.replace(".", "")))
                / "src"
                / (k + ".ASM")
            ).exists()
        }
    )
    names.update(GLOBAL_NAMES[version])
    names.update(
        {
            "TFB": "TDataFile",
            "TU": "TDataView",
            "YU": "PDataView",
            "YB": "POctet",
            "YI": "PInteger",
            "YS": "PString",
            "NLBQ": "TWriteProc",
            "NLVQ": "TReadProc",
        }
        if version == "1.41"
        else {}
    )
    if version == "1.51":
        for row in read_tsv("GLOBAL_MAP.TSV"):
            if row["1.51"]:
                names[row["1.51"].upper()] = row["pascal"]
        names.update(
            {
                "V_2808X20": "DosRegs",
                "V_3C42W": "ClockHour",
                "V_3C44W": "ClockMinute",
                "V_3C46W": "ClockSecond",
                "V_3C48W": "ClockFrac",
            }
        )
    elif version == "1.50":
        names.update(
            {
                "V_3CE8B": "ScreenCols",
                "V_3CEAB": "ScreenRows",
                "V_3CE4W": "VideoSeg",
                "V_0C60W": "LastKey",
                "V_BEAEW": "DosStatus",
                "V_BDDEW": "PortResult",
                "V_179CL": "ExitAddress",
                "V_17B2W": "BiosSeg",
                "V_17C0L": "SwapSize",
                "V_28DCX20": "DosRegs",
                "V_BE70B": "DirectVideo",
                "V_BE71B": "CheckSnow",
                "V_3CE9B": "CentreCol",
                "V_17C2W": "SwapSizeHi",
                "V_3D16W": "ClockHour",
                "V_3D18W": "ClockMinute",
                "V_3D1AW": "ClockSecond",
                "V_3D1CW": "ClockFrac",
                "V_3D26A4_L": "StartTimes",
                "V_3D4AA4_L": "StopTimes",
            }
        )
    else:
        names.update(
            {
                "M56F6": "VideoSeg",
                "M56FB": "CentreCol",
                "ICBCC": "DosStatus",
                "M1582": "LastKey",
                "I1A50": "BiosSeg",
                "L1A3A": "ExitAddress",
                "BCBDC": "StdInput",
                "BCCDC": "StdOutput",
                "TCBDC": "InputFile",
                "TCCDC": "OutputFile",
            }
        )
    return names, unit_names


def identifier_map(src, version, names, units):
    # Allocate only for identifiers already present in these compiler inputs.
    used = {name.upper() for name in names.values()}
    count = Counter()
    sources = []
    for path in sorted(src.iterdir()):
        if path.suffix not in (".PAS", ".ASM"):
            continue
        text = path.read_bytes().decode("cp437")
        if units.get(path.stem) == "ReleaseU":
            text = clean_tables(text, version)
        pattern = ASM_TOKEN if path.suffix == ".ASM" else TOKEN
        tokens = {
            m[0].upper()
            for m in pattern.finditer(text)
            if m[0][0].isalpha() or m[0][0] == "_"
        }
        sources.append((path, text, tokens))
        used.update(tokens)
    shared_types = ("TT.PAS", "TYPES.PAS")
    utilities = {path.name: text for path, text, _ in sources}
    type_counts = Counter()
    for name in shared_types:
        for match in re.finditer(
            r"(?im)^\s*(\w+)\s*=\s*(?:string\[(\d+)\]|array\[1\.\.(\d+)\] of (byte|char))",
            utilities.get(name, ""),
        ):
            old, string_size, array_size, kind = match.groups()
            if string_size:
                name = f"TStr{string_size}"
            else:
                name = f"T{kind.title()}Array{array_size}"
            type_counts[name] += 1
            names[old.upper()] = (
                name if type_counts[name] == 1 else f"{name}Form{type_counts[name]}"
            )
            used.add(names[old.upper()].upper())

    def unique(base):
        count[base] += 1
        candidate = base if count[base] == 1 else base + str(count[base])
        while candidate.upper() in used:
            count[base] += 1
            candidate = base + str(count[base])
        used.add(candidate.upper())
        return candidate

    from collections import defaultdict

    refs = defaultdict(Counter)
    for path, text, tokens in sources:
        if path.stem.startswith("U") and path.suffix == ".PAS":
            owner = units[path.stem]
            for key in re.findall(
                r"(?i)\b(?:m[0-9a-f]{4}|[vg]_[0-9a-f]{4}\w*)\b", text
            ):
                refs[key.upper()][owner] += 1
    globals_ = {}
    for path, text, _ in sources:
        if path.stem not in ("G1", "G2", "GLOBC", "GLOBV"):
            continue
        for match in re.finditer(r"(?im)^\s*(\w+)\s*:\s*(\w+)", text):
            old, kind = [item.upper() for item in match.groups()]
            if old in names:
                continue
            if OLD_GLOBAL[version].fullmatch(old):
                stem = TYPE_SUFFIX.get(kind.lower(), "Data")
                if re.fullmatch(r"B\d+", kind):
                    stem = {"B1": "Value", "B2": "Word", "B4": "Long"}.get(
                        kind, "Buffer"
                    )
                prefix = "Def" if units[path.stem] == "TermCnst" else ""
                stem = {
                    "Buffer": "Buf",
                    "Value": "Flag",
                    "Word": "Num",
                    "Data": "Area",
                    "Ptr": "Addr",
                    "Count": "Total",
                    "File": "Stream",
                    "Index": "Posn",
                }.get(stem, stem)
                if refs[old]:
                    owner = refs[old].most_common(1)[0][0]
                    prefix = owner.removeprefix("Ap").removeprefix("Term")[:4]
                globals_[old] = unique(prefix + stem)
    names.update(globals_)
    for path, text, tokens in sources:
        if path.name in shared_types:
            for token in sorted(tokens):
                if (
                    token not in names
                    and re.search(r"[_0-9]", token)
                    and not re.fullmatch(r"A[0-9]+", token)
                ):
                    names[token] = unique(type_name(token))
        unit = units.get(path.stem, ASM_NAMES.get(path.stem, path.stem.title()))
        aliases = {}
        for match in re.finditer(
            r"(?im)\b(\w+)\s*:\s*([\w]+)[^;\r\n]*?\s+absolute\s+(\w+)\s*;", text
        ):
            old, kind, base = match.groups()
            if old.upper() != base.upper() and base.upper() in names and len(old) > 2:
                aliases[old.upper()] = names[base.upper()] + TYPE_SUFFIX.get(
                    kind.lower(), "View"
                )
        for token in sorted(tokens):
            if token in names:
                continue
            if OLD_ROUTINE.fullmatch(token):
                owner = units.get("U" + token[1:5], unit)
                raise ValueError(f"Missing routine in PROC_MATCH.TSV: {owner} {token}")
            elif token in aliases:
                names[token] = unique(aliases[token])
            elif OLD_GLOBAL[version].fullmatch(token):
                names[token] = unique("Slot")
    return sources


def type_name(token):
    if token.startswith("TV"):
        return "TCallBack"
    if token.startswith("Z") or token.startswith("TE"):
        return "TCharSet"
    role = {"Q": "P", "R": "T", "Y": "TView", "V": "TVariant"}.get(token[0], "T")
    suffix = token.split("_")[-1]
    kind = {
        "B": "Octet",
        "I": "Integer",
        "L": "Long",
        "C": "Char",
        "P": "Pointer",
        "W": "Word",
        "S": "String",
    }.get(suffix, "Field")
    if suffix.startswith("S") and suffix[1:].isdigit():
        kind = "Text" + suffix[1:]
    if token.startswith("Y"):
        return "T" + kind + "View"
    if "_" in token and re.fullmatch("[A-F0-9]+", token.split("_")[0][1:]):
        return role + kind + "At" + str(int(token.split("_")[0][1:], 16))
    return role + kind + "Rec"


def local_names(text, names, asm):
    result = {}
    seen = {v.upper() for v in names.values()}
    index = Counter()
    pattern = ASM_TOKEN if asm else TOKEN
    ids = [
        m[0].upper()
        for m in pattern.finditer(text)
        if m[0][0].isalpha() or m[0][0] == "_"
    ]
    seen.update(ids)
    kinds = {
        k.upper(): v.lower() for k, v in re.findall(r"(?i)\b(\w+)\s*:\s*(\w+)", text)
    }
    pointer_types = {key.upper() for key in re.findall(r"(?i)\b(\w+)\s*=\s*\^", text)}
    locals_ = {
        m[0].upper()
        for m in pattern.finditer(text)
        if re.fullmatch(r"(?:z?[a-z]{1,2}|uu)[LMP][A-F]{1,4}", m[0])
    }
    declared_types = {
        k.upper(): t
        for k, t in re.findall(r"(?im)^([a-z]\w*)=(record|procedure|function)", text)
    }
    for key in dict.fromkeys(ids):
        if key in ("UPDATECRC32", "INC64", "DEC64", "INT2F", "SEG0040", "TEST8086"):
            continue
        if (
            key in names
            and not (asm and OLD_ASM.fullmatch(key) and key.startswith("L"))
        ) or key in (
            "USE16",
            "USE32",
            "INT64",
            "SEG0040",
            "SEG0000",
            "SEGB000",
            "SEGB800",
            "SEGA000",
            "TEST8086",
            "MSDOS",
            "MEMW",
            "FILEMODE",
        ):
            continue
        if asm:
            if not OLD_ASM.fullmatch(key):
                continue
            stem = (
                "Saved"
                if re.search(r"(?im)^" + key + r"\s+d[bwd]\s", text)
                else "Branch"
            )
        elif re.fullmatch(r"[UBWIOLST]P[A-F]", key):
            stem = "ParamView"
        elif re.fullmatch(r"P[A-F0-9]{1,2}|A\d+", key):
            stem = "Arg"
        elif re.fullmatch(r"[BIWPLT][A-F]{4}", key):
            stem = "Dos" + TYPE_SUFFIX.get(kinds.get(key), "Field")
        elif key not in locals_ and not re.search(r"[0-9_]", key):
            continue
        elif key.startswith("Q") and "_" in key:
            stem = "PField" if key in pointer_types else "Filler"
        elif re.fullmatch("R[0-9]+_.*|V[0-9]+", key):
            stem = (
                type_name(key)
                if not key.startswith("R")
                else "TBlock" + key[1:].split("_")[0]
            )
        elif key.startswith("YV"):
            stem = "PVariant"
        elif re.fullmatch(r"L[0-9A-F]+", key):
            stem = "Branch"
        elif re.fullmatch("W[0-9A-F]{4}_[0-9A-F]{4}_.*", key):
            stem = "PFields" if key.endswith("P") else "TFields"
        elif key in declared_types:
            stem = "TDataFields" if declared_types[key] == "record" else "THandler"
        elif key.startswith("V") and "_" in key:
            stem = "Item" + TYPE_SUFFIX.get(kinds.get(key), "Field")
        else:
            stem = {
                "array": "Buf",
                "byte": "Val",
                "word": "Num",
                "longint": "Total",
                "integer": "Idx",
                "pointer": "Addr",
            }.get(kinds.get(key), "Temp")
        index[stem] += 1
        candidate = stem if index[stem] == 1 else stem + str(index[stem])
        while candidate.upper() in seen:
            index[stem] += 1
            candidate = stem + str(index[stem])
        seen.add(candidate.upper())
        result[key] = candidate
    return result


def wrap(text):
    lines = []
    for line in text.split("\n"):
        line = line.rstrip()
        while len(line) > 122:
            quoted = False
            cut = 0
            for i, c in enumerate(line[:122]):
                if c == "'":
                    quoted = not quoted
                elif (
                    not quoted and c in " ,;(+=" and i > len(line) - len(line.lstrip())
                ):
                    cut = i + 1
            if not cut:
                break
            lines.append(line[:cut].rstrip())
            line = "  " + line[cut:].lstrip()
        lines.append(line)
    return "\r\n".join(lines).rstrip() + "\r\n"


def transform(path, text, names, unit):
    asm = path.suffix == ".ASM"
    regex = ASM_TOKEN if asm else TOKEN
    if path.parent.parent.name in ("terminate-150", "terminate-151") and not asm:
        text = style.inline_labels(text)
    local = local_names(text, names, asm)

    def rename(match):
        token = match[0]
        if token.startswith(("'", "$")):
            return token
        if token.startswith("{$"):
            if token[2:4].upper() in ("L ", "O "):
                return re.sub(
                    r"(?<=\s)(\w+)",
                    lambda item: names.get(item[0].upper(), item[0]),
                    token,
                    count=1,
                )
            return token
        if (asm and token.startswith(";")) or token.startswith(("{", "(*")):
            return " "
        upper = token.upper()
        return local.get(upper) or names.get(upper) or token

    changed = regex.sub(rename, text)
    if not asm:
        changed = style.format_pascal(changed)
        if path.parent.parent.name in ("terminate-150", "terminate-151"):
            changed = style.declarations(changed)
    header = style.title(unit, SEMANTIC, ROLES)
    if asm:
        changed = re.sub(
            r"(?im)^(\s*public\s+)([a-z]\w*(?:,[a-z]\w*)+)\s*$",
            lambda m: "\n".join("        public  " + p for p in m[2].split(",")),
            changed,
        )
        return "; " + header + "\r\n" + style.assembly(changed)
    return wrap("{ " + header + " }\n" + style.pascal(changed, unit, BANNED))


def main():
    global ROLES
    ROLES = {r["unit"]: r["role"] for r in read_tsv("UNIT_MAP.TSV")}
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("version", choices=("1.41", "1.50", "1.51"))
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    version = args.version
    dest = args.destination
    src = TERMINALS / ("terminate-" + ("142" if version == "1.41" else version.replace(".", ""))) / "src"
    output = dest / "src"
    output.mkdir(parents=True, exist_ok=True)
    if any(output.glob("*.PAS")) or any(output.glob("*.ASM")):
        raise SystemExit("Generate in a fresh directory to avoid stale units")
    names, units = pascal_names(version)
    sources = identifier_map(src, version, names, units)
    for path, text, _ in sources:
        unit = units.get(path.stem, ASM_NAMES.get(path.stem, path.stem))
        target = output / (ASM_NAMES.get(path.stem, unit).upper() + path.suffix)
        target.write_bytes(transform(path, text, names, unit).encode("cp437"))
    manifest = {"units": [], "link_order": []}
    if version == "1.41":
        main_source = (src / "TERMINAT.PAS").read_bytes().decode("cp437")
        uses = re.search(r"\buses\s+([^;]+);", main_source).group(1)
        manifest["link_order"] = [
            units[u.upper()] for u in re.findall(r"\w+", uses) if u.upper() in units
        ]
        manifest["units"] = [
            {"name": units[u]} for u in sorted(units) if re.fullmatch("U[0-9A-F]{4}", u)
        ]
    else:
        manifest = json.loads((src / "manifest.json").read_text())
        raw = (src / "SYSTEM.CFG").read_bytes()
        (output / "SYSTEM.CFG").write_bytes(
            b"; System identification text.\r\n"
            + next(line for line in raw.splitlines() if line.startswith(b"copyright="))
            + b"\r\n"
        )
        manifest["link_order"] = [
            units.get(name, name) for name in manifest["link_order"]
        ]
        for unit in manifest["units"]:
            old = unit["name"]
            unit["name"] = units[old]
            discovered = {
                name.upper(): int(name[-4:], 16)
                for name in OLD_ROUTINE.findall(
                    (src / f"{old}.PAS").read_bytes().decode("cp437")
                )
                if name.upper().startswith("P" + old[1:] + "_")
            }
            unit["routines"] = {
                names[name]: address
                for name, address in sorted(discovered.items())
                if name in names
            }
            unit.pop("done")
            unit.pop("stub")
    (output / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    (dest / "RECON").mkdir(exist_ok=True)
    with (dest / "RECON" / "SYMBOLS.TSV").open("w") as symbols:
        symbols.write("old\tpascal\n")
        for old, new in sorted(names.items()):
            symbols.write(f"{old}\t{new}\n")


if __name__ == "__main__":
    main()
