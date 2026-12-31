"""Prepare the Pascal compilation units and named TPU link tables for 4.00."""

import re, sys, json, subprocess
from collections import defaultdict
from pathlib import Path
from late import (
    shared_globals,
    ROOT,
    read,
    write,
    dump,
    replace,
    present,
    allocate,
    tables,
    global_names,
    branches,
    symbols,
    TOKEN,
    ASM_TOKEN,
)
from humanize import TYPE_SUFFIX

SRC = ROOT.parent / "terminate-400/src"
GLOBALS = {
    "G_E050": "StdOutput",
    "G_DEF8": "OpCrArea38",
    "G_0002": "MainArea",
    "G_0003": "ExecArea",
    "G_0004": "ExecArea2",
    "G_0005": "MainArea2",
    "G_0006": "MainArea3",
    "G_0007": "MainArea4",
    "G_0008": "ExecArea3",
    "G_000A": "ScrArea",
    "G_0015": "ScreenShades",
    "G_0024": "EmsPArea",
    "G_09D8": "ArchiveTypes",
    "G_0A08": "ImageTypes",
    "G_0148": "FormulaRank",
    "M_0040_0084_BYTE": "BiosLastRow",
    "M_0040_0010_WORD": "EquipmentFlags",
    "M_0040_0017_WORD": "ShiftFlags",
}
STRINGS = [
    ("54A0", "ReleaseInfo", 6),
    ("54A8", "ReleaseLineOne", 50),
    ("54DC", "ReleaseLineTwo", 50),
    ("5510", "ReleaseLineThree", 50),
    ("5544", "ReleaseLineFour", 50),
    ("5578", "ReleaseId", 8),
    ("5582", "ReleaseCode", 8),
    ("558C", "ReleaseFlag", 1),
    ("558E", "ReleaseMode", 1),
    ("5590", "ReleaseDate", 9),
    ("559A", "ReleaseCheck", 8),
    ("55A4", "ReleaseOrder", 6),
    ("55AC", "ReleaseText", 69),
    ("55F2", "ReleaseMessage", 69),
    ("5638", "ReleaseBuffer", 69),
]
EXTRA_TYPES = """type
  TSetting = 0..255;
  TBitMask = 0..255;
  TAction = 0..255;
  TFaxCode = packed record
    Code, Bits: word;
  end;
"""


def parse_pas_string(expr):
    out = bytearray()
    i = 0
    while i < len(expr):
        if expr[i] == "'":
            i += 1
            while i < len(expr):
                if expr[i] == "'":
                    if i + 1 < len(expr) and expr[i + 1] == "'":
                        out.append(ord("'"))
                        i += 2
                    else:
                        i += 1
                        break
                else:
                    out.extend(expr[i].encode("cp437"))
                    i += 1
        elif expr[i] == "#":
            j = i + 1
            while j < len(expr) and expr[j].isdigit():
                j += 1
            out.append(int(expr[i + 1 : j]))
            i = j
        else:
            i += 1
    return bytes(out)


def distribution(text):
    lines = []
    for offset, name, length in STRINGS:
        m = re.search(rf"(?m)^  g_{offset}:=(.*?);$", text)
        assert m, f"Missing g_{offset}"
        raw = parse_pas_string(m.group(1))
        assert len(raw) == length, (offset, len(raw), length)
        expr = "+\n    ".join(
            "".join("#" + str(c) for c in raw[i : i + 21]) for i in range(0, length, 21)
        )
        lines.append("  g_" + offset + ":=" + expr + ";")
    return (
        text[: text.index("  g_54A0:=")]
        + "\n".join(lines)
        + "\n"
        + text[text.index("end;", text.index("  g_5638:=")) :]
    )


def local(text, names, asm=False):
    local = names.copy()
    assign = allocate(local)
    for m in re.finditer(r"(?im)^\s*([tp]\d+)\s*=\s*([^;\n]+)", text):
        k, t = m.groups()
        if t.startswith("string["):
            stem = "TStr" + re.search(r"\d+", t)[0]
        elif t.startswith("^"):
            stem = "P" + local.get(t[1:].upper(), t[1:].title()).removeprefix("T")
        elif t.startswith("array"):
            ar = re.fullmatch(r"array\[0\.\.(\d+)\] of (byte|char|word)", t)
            stem = (
                "T" + ar[2].title() + "Array" + str(int(ar[1]) + 1) if ar else "TItems"
            )
        elif t.startswith("set"):
            stem = "TCharSet"
        elif t.startswith(("procedure", "function")):
            stem = "TCallBack"
        elif t.startswith("record case"):
            stem = "TView"
        else:
            stem = "TFields"
        assign(k, stem)
    kinds = {
        k.upper(): v.lower() for k, v in re.findall(r"(?i)\b(\w+)\s*:\s*(\w+)", text)
    }
    for m in (ASM_TOKEN if asm else TOKEN).finditer(text):
        key = m[0]
        k = key.upper()
        if k in local or not key[0].isalpha() or not re.search("[0-9_]", key):
            continue
        if re.fullmatch(r"L_?[A-F0-9]+", key):
            stem = "Branch"
        elif asm or k in ("UPDATECRC32", "INC64", "DEC64", "SEG0040", "TEST8086"):
            continue
        elif re.match("a[bcd]?_", key) or re.fullmatch("a[0-9]+", key):
            stem = "ArgView" if "_o" in key else "Arg"
        elif re.match("v[bcd]?_", key):
            stem = {
                "byte": "Value",
                "word": "Num",
                "integer": "Idx",
                "boolean": "Flag",
                "pointer": "Addr",
                "longint": "Total",
                "char": "Letter",
            }.get(kinds.get(k), "Temp")
        elif key.startswith("w"):
            stem = "Field" + TYPE_SUFFIX.get(kinds.get(k), "Data")
        elif key.startswith(("x", "y")):
            stem = "Filler"
        elif key.startswith("v"):
            stem = "Dispatch"
        elif key.startswith("c_"):
            stem = "Data" + TYPE_SUFFIX.get(kinds.get(k), "View")
        elif key == "s_":
            stem = "Fields"
        elif key.startswith("po"):
            stem = "PObjectView"
        elif key.startswith("o"):
            stem = "TObjectView"
        elif key.startswith("m_"):
            stem = "BiosData"
        elif re.match("[OR]", key):
            raise ValueError(key)
        else:
            stem = "Temp"
        assign(k, stem)
    return local


def apply_termcnst_decoded(text, transfer):
    """Replace raw DATA.PAS declarations with decoded Pascal constants."""
    text = text.replace("\nconst\n", "\n" + EXTRA_TYPES + "\nconst\n", 1)
    by_name = {info["name"]: info for info in transfer.values()}
    lines = text.splitlines()
    out = []
    i = 0
    while i < len(lines):
        m = re.match(r"^  ([A-Za-z]\w*):\s*", lines[i])
        if m and m.group(1) in by_name:
            info = by_name[m.group(1)]
            # Skip raw declaration lines up to ';'
            while not lines[i].rstrip().endswith(";"):
                i += 1
            for c in info["comments"]:
                out.append(c)
            out.append(info["decl"])
        else:
            out.append(lines[i])
        i += 1
    return "\n".join(out) + "\n"


def write_build_bat(dst, parts):
    asms = sorted(p.stem.upper() for p in (dst / "src").glob("*.ASM"))
    lines = [
        "@echo off",
        "rem Terminate 4.00 - Turbo Pascal 7.00 and Turbo Assembler 3.0",
        "if exist DOSOUT\\NUL goto exists",
        "if exist DOSOUT\\*.* goto exists",
        "md DOSOUT",
        "if errorlevel 1 goto end",
        "cd DOSOUT",
        "rem Assemble the resident routines.",
    ]
    for a in asms:
        lines.append(f"tasm /mu /m2 ..\\SRC\\{a}.ASM,{a}.OBJ")
        lines.append("if errorlevel 1 goto failed")
    lines += [
        "tpc ..\\DOS\\STAGE.PAS /E.",
        "if errorlevel 1 goto failed",
        "copy ..\\SRC\\SYSLONG.PAS > nul",
        "if errorlevel 1 goto failed",
        "tpc /B SYSLONG.PAS",
        "if errorlevel 1 goto failed",
        "rem Rebuild IMPORTS from the unit interface before every compile.",
    ]
    for stem in sorted(n[:8].upper() for n in parts):
        lines.append(f"call ..\\DOS\\UNIT.BAT {stem}")
    lines += [
        "if exist FAILED goto failed",
        "echo Units compiled. Run python3 build.py on the host for the",
        "echo byte-exact TPU and overlay link and installer comparison.",
        "goto done",
        ":failed",
        "echo Build stopped. Check the compiler messages.",
        ":done",
        "cd ..",
        "goto end",
        ":exists",
        "echo Rename or remove DOSOUT before starting a new build.",
        ":end",
    ]
    (dst / "BUILD.BAT").write_bytes(("\r\n".join(lines) + "\r\n").encode("ascii"))


def make(dst, transfer_path=None):
    out = dst / "src"
    out.mkdir(exist_ok=True, parents=True)
    units, names = tables("4.00")
    units["E12EF"] = "Reserved"
    names.update(GLOBALS)
    names.update(shared_globals("4.00"))
    # Borland DOS entry points in the order linked by this program.
    offsets = "0000 0005 0027 003B 0060 0077 0089 0098 00B1 00CC 00F0 010E 0135 0154 0192 01D0 0214 024C 0264 0277 02E0 03A9 040D 047B 050F 0514 051F 057C"
    api = "DosVersion GetDate SetDate GetTime SetTime GetCBreak SetCBreak DiskFree DiskSize GetFAttr SetFAttr GetFTime SetFTime FindFirst FindNext UnpackTime PackTime GetIntVec SetIntVec FSearch FExpand FSplit GetEnv Exec DosExitCode MsDos Intr SwapVectors"
    for off, fn in zip(offsets.split(), api.split(), strict=True):
        names["R157F_" + off] = fn
    names.update({"G_" + offset: n for offset, n, _ in STRINGS})
    names.update(
        {
            "O104_01D5": "InitReleaseTables",
            "O104_02F7": "LoadReleaseInfo",
            "O027_013F": "InitCommObj",
            "R000B_0FD3": "RunTerminate",
        }
    )
    transfer = json.loads(Path(transfer_path).read_text()) if transfer_path else {}
    # Reserve special decoded names from TERMCNST (non-*Area) before auto-naming
    used_vals = {v.upper() for v in names.values()}
    for g4, info in sorted(transfer.items()):
        nm = info["name"]
        if g4 not in names and not re.search(r"Area\d*$", nm) and nm.upper() not in used_vals:
            names[g4] = nm
            used_vals.add(nm.upper())

    link, man, lib = [
        json.loads((SRC / (n + ".json")).read_text())
        for n in ("link", "manifest", "library")
    ]
    files = {}
    for part, d in man.items():
        base, _, num = part.partition(".")
        unit = units[base]
        if num:
            unit = unit[:7] + str(int(num) + 1)
        files[part] = unit
    assert len(set(x.upper()[:8] for x in files.values())) == len(files)
    data = {
        p: read(p)
        for p in sorted(SRC.iterdir())
        if p.suffix in (".PAS", ".EXT", ".ASM")
    }
    f = SRC / "O104.PAS"
    data[f] = distribution(data[f])
    sources = [
        (units[man[p.stem]["unit"]], t)
        for p, t in data.items()
        if p.stem in man and p.suffix != ".EXT"
    ]
    global_names(sources, names, re.compile(r"\bg_[0-9A-F]{4}\b"))
    assign = allocate(names)
    for t in data.values():
        for m in re.finditer(r"\b(g_[A-F0-9]{4})(?:_(\w+))?\b", t):
            base = assign(m[1], "CnstArea")
            if m[2]:
                assign(m[0], base + TYPE_SUFFIX.get(m[2], "View"))
        for m in re.finditer(
            r"(?i)\b(constructor|destructor|function|procedure)\s+(?:\w+\.)?([OR][0-9A-F]{3,4}_[0-9A-F]{4})\b",
            t,
        ):
            key = m[2]
            stem = {
                "constructor": "Init",
                "destructor": "Done",
                "function": "Get",
                "procedure": "Update",
            }[m[1].lower()]
            assign(key, stem + units[key.split("_")[0]])
    routines = defaultdict(dict)

    def routine(u, o):
        name = assign(f"{u}_{o:04X}", "Call" + units[u])
        routines[units[u]][name] = o
        return name

    def pair(x):
        return [units[x[0]], routine(*x)] if x else None

    for u, vals in link["exports"].items():
        link["exports"][u] = [routine(u, o) for o in vals]
    for u, o in link["init"].items():
        link["init"][u] = routine(u, o)
    for k in ("exports", "init", "residue", "constants"):
        link[k] = {units[u]: v for u, v in link[k].items()}
    link["order"] = [units[u] for u in link["order"]]
    link["system"] = units[link["system"]]
    for row in lib["blocks"]:
        row[2] = units[row[2]]
    for row in lib["map"]:
        k, v = row
        if v[0] in units:
            if k[1] == 0:
                row[1] = pair(v)
            else:
                v[0] = units[v[0]]
    parts = {}
    addr = {}
    for part, d in man.items():
        u = d["unit"]
        d["unit"] = units[u]
        for key in ("porder", "eorder"):
            d[key] = list(map(pair, d[key]))
        d["procs"] = [routine(u, o) for o in d["procs"]]
        d.pop("pools")
        for g in d["gnames"]:
            addr[names[g.upper()]] = int(g[2:6], 16)
        d["gnames"] = [names[g.upper()] for g in d["gnames"]]
        if "asm" in d and part != "DATA":
            d["assembler"] = part
        parts[files[part]] = d
    link["routines"] = routines
    link["globals"] = addr
    link["program"] = {"TermMain": "RunTerminate"}
    dump(out / "link.json", link)
    dump(out / "manifest.json", parts)
    dump(out / "library.json", lib)

    # Filter transfer map to only entries whose assigned name matches info["name"]
    active_transfer = {
        g4: info for g4, info in transfer.items() if names.get(g4) == info["name"]
    }

    for part, unit in files.items():
        pas, ext = [data[SRC / (part + "." + x)] for x in ("PAS", "EXT")]
        shared = names.copy()
        if part == "DATA":
            shared.update(
                {
                    k: "T" + v + "Object"
                    for k, v in units.items()
                    if re.fullmatch("O[0-9]+", k)
                }
            )
        if part == "O102":

            def timer(m):
                tmap = {
                    "v_2": "ClockHour",
                    "v_4": "ClockMinute",
                    "v_6": "ClockSecond",
                    "v_8": "ClockFrac",
                }
                return re.sub(r"\bv_[2468]\b", lambda x: tmap[x[0]], m[0])

            pas = re.sub(
                r"(?ms)^procedure O102_(?:0000|00EA)\(.*?;\nvar\n.*?^end;", timer, pas
            )
        subset = local(ext + "\n" + pas, shared)
        for text, suffix in ((pas, ".PAS"), (ext, ".EXT")):
            text = replace(branches(text), subset)
            text = (
                text.replace("unit T;", f"unit {unit};")
                .replace("unit EXT;", "unit Imports;")
                .replace("uses EXT;", "uses Imports;")
            )
            text = re.sub(r"(?m)^[ \t]+$", "", text)
            header = "Declarations for " + unit + "." if suffix == ".EXT" else None
            rendered = present(
                text,
                man[part]["unit"],
                head=(
                    "Default settings and shared tables."
                    if part == "DATA" and not header
                    else header
                ),
            )
            if part == "DATA" and suffix == ".PAS" and active_transfer:
                rendered = apply_termcnst_decoded(
                    rendered.replace("\r\n", "\n"), active_transfer
                ).replace("\n", "\r\n")
            write(out / (unit.upper()[:8] + suffix), rendered)
        asm = SRC / (part + ".ASM")
        if asm in data:
            if part == "CHARSETS":
                # Identical 1,560-byte VT100/national tables shared with 5.00
                cs_bytes = subprocess.check_output(
                    ["git", "show", "master:src/CHARSETS.ASM"], cwd=ROOT
                )
                (out / "CHARSETS.ASM").write_bytes(cs_bytes)
            else:
                text = data[asm]
                write(
                    out / asm.name,
                    present(
                        replace(text, local(text, names, True), True),
                        part,
                        True,
                        head="Low-level services for " + man[part]["unit"] + ".",
                    ),
                )
    text = replace(data[SRC / "TERMINAT.PAS"], {**names, **units})
    write(out / "TERMINAT.PAS", present(text, "Terminat"))
    for suffix in ("PAS", "ASM"):
        name = "SYSLONG." + suffix
        write(
            out / name,
            present(
                replace(read(SRC.parent / "hand" / name), {}, suffix == "ASM"),
                "SysLong",
                suffix == "ASM",
            ),
        )
    cfg = read(SRC.parent / "hand/SYSTEM.CFG")
    write(
        out / "SYSTEM.CFG",
        "; System identification text.\r\n"
        + next(x for x in cfg.splitlines() if x.startswith("copyright="))
        + "\r\n",
    )
    symbols(dst, {**names, **units})
    write_build_bat(dst, parts)


if __name__ == "__main__":
    make(Path(sys.argv[1]), sys.argv[2] if len(sys.argv) > 2 else None)
