"""Prepare the Pascal compilation units and named TPU link tables for 5.00."""

import re, sys, json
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
    release,
    TOKEN,
    ASM_TOKEN,
)
from humanize import TYPE_SUFFIX

SRC = ROOT.parent / "terminate-500/src"
GLOBALS = {
    "G_E592": "StdOutput",
    "G_E43A": "OpCrArea38",
    "G_0002": "MainArea",
    "G_0003": "ExecArea",
    "G_0004": "ExecArea2",
    "G_0005": "MainArea2",
    "G_0006": "MainArea3",
    "G_0007": "MainArea4",
    "G_0008": "ExecArea3",
    "G_000C": "ScrArea",
    "G_0017": "ScrArea2",
    "G_0026": "EmsPArea",
    "M_0040_0084_BYTE": "BiosLastRow",
    "M_0040_0010_WORD": "EquipmentFlags",
    "M_0040_0017_WORD": "ShiftFlags",
}
STRINGS = [
    ("5798", "ReleaseInfo", 6),
    ("57A0", "ReleaseLineOne", 50),
    ("57D4", "ReleaseLineTwo", 50),
    ("5808", "ReleaseLineThree", 50),
    ("583C", "ReleaseLineFour", 50),
    ("5870", "ReleaseId", 8),
    ("587A", "ReleaseCode", 8),
    ("5884", "ReleaseFlag", 1),
    ("5886", "ReleaseMode", 1),
    ("5888", "ReleaseDate", 9),
    ("5892", "ReleaseCheck", 8),
    ("589C", "ReleaseOrder", 6),
    ("58A4", "ReleaseText", 69),
    ("58EA", "ReleaseMessage", 69),
    ("5930", "ReleaseBuffer", 69),
]


def distribution(text, target):
    from tempfile import TemporaryDirectory

    with TemporaryDirectory() as tmp:
        data = release.reference("5.00", tmp, target)
    start = 1447166
    lines = []
    for offset, name, length in STRINGS:
        assert data[start] == length
        start += 1
        raw = data[start : start + length]
        start += length
        expr = "+\n    ".join(
            "".join("#" + str(c) for c in raw[i : i + 21]) for i in range(0, length, 21)
        )
        lines.append("  g_" + offset + ":=" + expr + ";")
    assert start == 1447635
    return (
        text[: text.index("  g_5798:=")]
        + "\n".join(lines)
        + "\n"
        + text[text.index("end;", text.index("  g_5930:=")) :]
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


def make(dst, target=None):
    out = dst / "src"
    out.mkdir(exist_ok=True, parents=True)
    units, names = tables("5.00")
    units["E13A6"] = "Reserved"
    names.update(GLOBALS)
    names.update(shared_globals("5.00"))
    # Borland DOS entry points in the order linked by this program.
    offsets = "0000 0005 0027 003B 0060 0077 0089 0098 00B1 00CC 00F0 010E 0135 0154 0192 01D0 0214 024C 0264 0277 02E0 03A9 040D 047B 050F 0514 051F 057C"
    api = "DosVersion GetDate SetDate GetTime SetTime GetCBreak SetCBreak DiskFree DiskSize GetFAttr SetFAttr GetFTime SetFTime FindFirst FindNext UnpackTime PackTime GetIntVec SetIntVec FSearch FExpand FSplit GetEnv Exec DosExitCode MsDos Intr SwapVectors"
    for off, fn in zip(offsets.split(), api.split(), strict=True):
        names["R1637_" + off] = fn
    names.update({"G_" + offset: n for offset, n, _ in STRINGS})
    names.update(
        {
            "O106_01D5": "InitReleaseTables",
            "O106_02F7": "LoadReleaseInfo",
            "O026_013F": "InitCommObj",
        }
    )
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
    f = SRC / "O106.PAS"
    data[f] = distribution(data[f], target)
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
        if part == "O104":

            def timer(m):
                names = {
                    "v_2": "ClockHour",
                    "v_4": "ClockMinute",
                    "v_6": "ClockSecond",
                    "v_8": "ClockFrac",
                }
                return re.sub(r"\bv_[2468]\b", lambda x: names[x[0]], m[0])

            pas = re.sub(
                r"(?ms)^procedure O104_(?:0000|00EA)\(.*?;\nvar\n.*?^end;", timer, pas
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
            write(
                out / (unit.upper()[:8] + suffix),
                present(
                    text,
                    man[part]["unit"],
                    head=(
                        "Default settings and shared tables."
                        if part == "DATA" and not header
                        else header
                    ),
                ),
            )
        asm = SRC / (part + ".ASM")
        if asm in data:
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


if __name__ == "__main__":
    make(Path(sys.argv[1]), sys.argv[2] if len(sys.argv) > 2 else None)
