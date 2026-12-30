"""Maintain the shared Pascal vocabulary for the separately compiled releases."""

from collections import Counter, defaultdict
import re, json, sys
from pathlib import Path
import humanize as h
import style, notes
from humanize import TOKEN, ASM_TOKEN, BANNED, read_tsv

ROOT = h.RECON.parent
sys.path.insert(0, str(ROOT / "tools"))
import release


def read(f):
    return f.read_bytes().decode("cp437").replace("\r", "")


def write(f, s):
    f.parent.mkdir(exist_ok=True, parents=True)
    f.write_bytes(s.encode("cp437"))


def dump(f, value):
    f.write_text(json.dumps(value, indent=2) + "\n")


def tables(version):
    units = {r[version]: r["unit"] for r in read_tsv("UNIT_MAP.TSV") if r[version]}
    names = {r[version]: r["pascal"] for r in read_tsv("PROC_MATCH.TSV") if r[version]}
    return units, names


def symbols(dst, names):
    (dst / "RECON").mkdir(exist_ok=True)
    (dst / "RECON/SYMBOLS.TSV").write_text(
        "old\tpascal\n" + "".join(f"{k}\t{v}\n" for k, v in sorted(names.items()))
    )


def allocate(names):
    seen = {x.upper() for x in names.values()}
    counts = Counter()

    def name(old, stem):
        key = old.upper()
        if key not in names:
            while True:
                counts[stem] += 1
                n = counts[stem]
                value = stem + (str(n) if n > 1 else "")
                if value.upper() not in seen:
                    break
            seen.add(value.upper())
            names[key] = value
        return names[key]

    return name


def heading(unit):
    if unit in notes.TITLES:
        return notes.TITLES[unit] + "."
    roles = {
        r["unit"]: r["role"].split(",")[0].split(" (")[0]
        for r in read_tsv("UNIT_MAP.TSV")
    }
    topic = roles.get(unit, "")
    if not topic or re.search(
        r"OVL|RES\d|[?\x60]|resembl|unknown|\bunit\b|compiler|assembler part|\bobject type\b|\d{4}",
        topic,
        re.I,
    ):
        topic = {
            "AnceOf": "Communications object services",
            "DosUti32": "Inline communications services",
            "DosUti33": "Terminal unit interfaces",
            "DosUti35": "DOS and system services",
            "DosUti36": "Long integer routines",
            "DosUti37": "Terminal data tables",
            "KeyTables": "Table operations",
            "SetupIntl": "International settings and keyboard options",
            "TermCnst": "Default settings and shared tables",
            "Run": "Run-time support",
        }.get(unit, "")
    if not topic:
        topic = next(
            (
                t
                for k, t in [
                    ("Clos", "File and resource handling"),
                    ("DosUti", "DOS utilities"),
                    ("Obje", "Object methods"),
                    ("SmalHel", "Support routines"),
                    ("Asyn", "Asynchronous communications"),
                ]
                if unit.startswith(k)
            ),
            re.sub("(?<=[a-z])(?=[A-Z])", " ", unit).rstrip("0123456789") + " routines",
        )
    return style.title(unit, h.SEMANTIC, {unit: topic})


def replace(text, names, asm=False):
    def sub(m):
        t = m[0]
        if t.startswith("{$"):
            return (
                re.sub(
                    r"(?i)(?<=\s)\w+",
                    lambda x: names.get(x[0].upper(), x[0]),
                    t,
                    count=1,
                )
                if t[2:4].upper() in ("L ", "O ")
                else t
            )
        if t.startswith((";", "{", "(*")):
            return " "
        return names.get(t.upper(), t)

    return (ASM_TOKEN if asm else TOKEN).sub(sub, text)


def present(text, unit, asm=False, head=None):
    title = head or heading(unit)
    if asm:
        text = re.sub(
            r"(?im)^(\s*public\s+)(\w+(?:,\w+)+)\s*$",
            lambda m: "\n".join("        public  " + p for p in m[2].split(",")),
            text,
        )
        return "; " + title + "\r\n" + style.assembly(text)
    text = style.format_pascal(text)
    text = re.sub(r"(?m)^[ \t]*\{ [^}]+ \}\n", "", style.pascal(text, unit, BANNED))
    text = re.sub(r"[ \t]+\{ [^}]+ \}$", "", text, flags=re.M)
    if not head:
        text = notes.annotate(text, unit)
    return h.wrap("{ " + title + " }\n" + text)


def global_names(sources, names, pattern):
    refs = defaultdict(Counter)
    for owner, text in sources:
        for m in pattern.finditer(text):
            if owner != "TermCnst" or not refs[m[0].upper()]:
                refs[m[0].upper()][owner] += 1
    assign = allocate(names)
    for key, owners in sorted(refs.items()):
        owner = owners.most_common(1)[0][0]
        base = owner.removeprefix("Term").removeprefix("Ap")[:4]
        assign(key, base + "Area")


def branches(text):
    labels = {}

    def sub(m):
        t = m[0]
        if not t.startswith("@"):
            return t
        prefix = "@@Branch" if t.startswith("@@") else "@Branch"
        return labels.setdefault(t, prefix + str(len(labels) + 1))

    return re.sub(r"'(?:[^'\n]|'')*'|(@@[a-fA-F0-9]+|@[a-fA-F0-9]{4})\b", sub, text)


def local3(text, names, asm):
    local = names.copy()
    assign = allocate(local)
    kinds = {
        k.upper(): v.lower() for k, v in re.findall(r"(?i)\b(\w+)\s*:\s*(\w+)", text)
    }
    for m in (ASM_TOKEN if asm else TOKEN).finditer(text):
        key = m[0]
        if key.upper() in local or key.startswith(("'", ";", "{", "(*", "$")):
            continue
        k = key.upper()
        if asm:
            if re.fullmatch("L[0-9A-F]+", key):
                assign(k, "Branch")
            continue
        if not re.search("[0-9_]", key) and not re.fullmatch("[abuv][A-F]+", key):
            continue
        if k in (
            "SEG0040",
            "SEG0000",
            "SEGB800",
            "SEGB000",
            "SEGA000",
            "TEST8086",
            "INC64",
            "DEC64",
            "UPDATECRC32",
            "INT2F",
            "TSET32",
            "TSET17",
            "TBITS8",
            "USE16",
            "USE32",
            "INT64",
        ) or re.fullmatch(r"TStr\d+", key):
            continue
        if not key[0].isalpha():
            continue
        if re.match(r"(?:OVL|RES)\d", k):
            raise ValueError(key)
        if re.fullmatch("[ab][0-9A-F]+", key):
            stem = "Arg" if key[0] == "a" else "InnerArg"
        elif re.fullmatch("L[0-9A-F]+", key):
            stem = "Branch"
        elif re.match("PT", key):
            stem = "PFields"
        elif re.match("TA", key):
            stem = "TItems"
        elif re.match("TE", key):
            stem = "TItem"
        elif re.match("TR", key):
            stem = "TFields"
        elif re.match("TW", key):
            stem = "TView"
        elif re.match("W", key):
            stem = "Field" + h.TYPE_SUFFIX.get(key.split("_")[-1].lower(), "Data")
        elif re.match("x", key):
            stem = "Filler"
        elif re.match("T", key):
            stem = "TDataFields"
        elif re.match("P", key):
            stem = "PDataFields"
        else:
            stem = {
                "byte": "Value",
                "word": "Num",
                "longint": "Total",
                "pointer": "Addr",
                "string": "TextBuf",
                "integer": "Idx",
            }.get(kinds.get(k), "Temp")
        assign(key, stem)
    return local


def shared_globals(version):
    return {r[version]: r["pascal"] for r in read_tsv("GLOBAL_MAP.TSV") if r[version]}


def make3(dst):
    s = h.TERMINALS / "terminate-300/src"
    out = dst / "src"
    units, names = tables("3.00")
    names.update(units)
    names.update(
        {
            "G22E2": "SwapBytes",
            "G22E2L": "SwapSize",
            "G22E4": "SwapSizeHi",
            "G22E6": "SwapToEms",
            "G22E7": "SwapToDisk",
            "G22E8B": "SwapToXms",
            "G1025": "ScreenCols",
            "G1026": "CentreCol",
            "G1027": "ScreenRows",
            "G1046": "VideoSeg",
            "G1008W": "LastKey",
            "DOSERRORW": "DosStatus",
            "EXITPROCL": "ExitAddress",
            "GA7A6S60": "ShellDirectory",
            "G227D": "BiosSeg",
            "TV349": "TCommObject",
            "PV349": "PCommObject",
            "TSET1_6": "TDigits",
            "SYSTEMA": "SysLong",
        }
    )
    longs = dict(
        zip(
            ("010F", "0EAF", "0EC7", "0EE2", "0F5A", "0F66"),
            ("HaltError", "MoveRecord", "LongMul", "LongDiv", "LongShr", "LongShl"),
        )
    )
    names.update({"SYSTEM_" + a: n for a, n in longs.items()})
    j = json.loads((s / "manifest.json").read_text())
    data = {u: read(s / "units" / (u + ".PAS")) for u in j["units"]}
    assign = allocate(names)
    for u, d in j["units"].items():
        for start, *_ in d["routines"]:
            old = f"{u}_{start:04X}"
            if old not in names:
                kind = next(
                    (
                        x
                        for x in ("constructor", "destructor", "procedure", "function")
                        if re.search(r"\b" + x + r" (?:\w+\.)?" + old + r"\b", data[u])
                    ),
                    None,
                )
                stem = {
                    "constructor": "Init",
                    "destructor": "Done",
                    "procedure": "Update",
                    "function": "Get",
                    None: "Block",
                }[kind]
                assign(old, stem + units[u])
        names["ZZ_" + u] = "Link" + units[u]
        for obj in re.findall(r"\b(O_\w+)=object", data[u]):
            assign(obj, "T" + units[u] + "Object")
            names["P" + obj] = "P" + names[obj][1:]
    for p in (s / "asm").glob("*.ASM"):
        names[p.stem] = units[p.stem[:-1]]
    for m in re.finditer(r"\b(TBuf|TChr)(\d+)", read(s / "common/TYP.PAS")):
        names[m[0].upper()] = ("TByteArray" if m[1] == "TBuf" else "TCharArray") + m[2]
    for t in re.findall(r"\bTF[\dA-FV]+(?==)", read(s / "common/TYP.PAS")):
        assign(t, "TCallBack")
    for t in re.findall(
        r"(?:procedure|function) (V[\dA-F]+)", read(s / "common/TYP.PAS")
    ):
        assign(t, "Dispatch")
    sources = [(units[u], t) for u, t in data.items()]
    sources += [
        (units[p.stem[:-1]], read(p)) for p in sorted((s / "asm").glob("*.ASM"))
    ]
    sources += [
        ("TermCnst", read(p))
        for p in sorted(s.rglob("*.PAS"))
        if p.parent.name != "units"
    ]
    global_names(sources, names, re.compile(r"\b[Gg][\dA-F]{4}\b"))
    assign = allocate(names)
    for unit, t in sources:
        for m in re.finditer(r"\b([Gg][0-9A-F]{4})(\w+)\s*:\s*(\w+)", t):
            assign(
                m[1] + m[2],
                names.get(m[1].upper(), unit)
                + "%s" % h.TYPE_SUFFIX.get(m[3].lower(), "View"),
            )
    names.update(shared_globals("3.00"))
    profiles = {}
    for p in sorted(
        s.rglob("*.*"), key=lambda p: (p.parent.parent.name != "globals", p)
    ):
        if p.suffix not in (".ASM", ".PAS"):
            continue
        kind = p.parent.name
        asm = p.suffix == ".ASM"
        unit = names[p.stem]
        base = unit.upper()[:8]
        path = out
        if p.parent.parent.name == "globals":
            if p.stem == "G":
                prefix = read(p).split("const\n", 1)[1].split("G0024:", 1)[0]
                profiles[units[kind]] = {
                    "G000A": "ShortHead",
                    "G0012": "SmallHead",
                    "G001A": "MidHead",
                    "G0022": "TailHead",
                }[prefix.strip()[:5]]
            continue
        ext = {"stubs": ".INT", "drivers": ".DRV"}.get(kind, p.suffix)
        text = branches(read(p))
        local = local3(text, names, asm)
        if p.stem == "LIB":
            local = {}
        text = replace(text, local, asm)
        if p.stem == "G":
            a, b = text.split("const\n", 1)
            before, after = b.split("  " + names["G0024"] + ":", 1)
            parts = []
            for key in sorted(set(profiles.values())):
                owner = next(u for u, k in profiles.items() if k == key)
                raw = read(
                    s
                    / "globals"
                    / next(x for x, v in units.items() if v == owner)
                    / "G.PAS"
                )
                prefix = raw.split("const\n", 1)[1].split("  G0024:", 1)[0]
                parts += [
                    "{$IFDEF " + key + "}",
                    replace(prefix, names).rstrip(),
                    "{$ELSE}",
                ]
            text = (
                a
                + "const\n"
                + "\n".join(parts)
                + "\n"
                + before
                + "{$ENDIF}\n" * len(set(profiles.values()))
                + "  "
                + names["G0024"]
                + ":"
                + after
            )
        if kind == "library" and not asm:
            text = re.sub(r"^program \w+;", f"program {unit};", text)
        title = {
            "drivers": f"Link the {unit} routines.",
            "stubs": f"{unit} interface.",
        }.get(kind)
        write(path / (base + ext), present(text, unit, asm, title))
    j["profiles"] = profiles
    symbols(dst, names)
    manifest3(j, s, out, units, names, longs)


def manifest3(j, s, out, units, names, longs):
    import timg, struct
    import iced_x86 as ix
    from tempfile import TemporaryDirectory

    with TemporaryDirectory() as tmp:
        f = Path(tmp) / "reference.exe"
        f.write_bytes(release.reference("3.00", tmp))
        ref = timg.Img(f)
    link = j["link"]
    # The older build maps both assembler data and procedures as code blocks.
    # Record which parts require relocation, without retaining the images.
    pos = 0
    refcode = {}
    overlays = iter(ref.ov)
    for u in link["order"]:
        if u in link["extra"]:
            link["extra"][u] = ref.img[pos : pos + link["extra"][u]].hex()
            pos += len(link["extra"][u]) // 2
        if u in link["entries"]:
            ov = next(overlays)
            assert pos == ov.seg * 16
            refcode[u] = ov.code
            pos += 32 + 5 * ov.ec
        else:
            n = link["sizes"][u]
            refcode[u] = ref.img[pos : pos + n]
            pos += n
        pos = (pos + 15) & ~15
    system = refcode["SYSTEM"][612:650]
    (out / "SYSTEM.CFG").write_bytes(
        b"; System identification text.\r\ncopyright=" + system + b"\r\n"
    )

    def renamed(d):
        return {units[k]: v for k, v in d.items()}

    for u, d in j["units"].items():
        path = s.parent / "build/out" / ("w_" + u)
        im = timg.Img(path / "m.exe")
        start = int(
            re.search(
                r"^ ([0-9A-F]{5})H .*? " + u + r"\s+CODE",
                (path / "m.map").read_text(encoding="cp437"),
                re.M,
            )[1],
            16,
        )
        target = refcode[u]
        routines = {}

        def symbol(o):
            return names[f"{u}_{o:04X}"]

        for o, e, ca, lo in d["routines"]:
            addr = start + ca
            code = im.img[addr : addr + e - o]
            pool = bytearray(im.img[addr - (o - lo) : addr])
            for r in im.rel:
                if addr - len(pool) <= r < addr:
                    struct.pack_into("<H", pool, r - addr + len(pool), pos // 16)
            if pool != target[lo:o]:
                lo = o
            rec = [o, e, ca, lo]
            routines[symbol(o)] = rec
            if o not in d.get("tset", []):
                continue
            if code == target[o:e] and not any(
                addr <= r < addr + e - o for r in im.rel
            ):
                d.setdefault("plain", []).append(symbol(o))
            else:
                for p in d.get("offs", []):
                    if o <= p < e:
                        size = ix.Decoder(16, code[p - o :]).decode().len
                        if target[p : p + size] == code[p - o : p - o + size]:
                            d.setdefault("fixed", []).append(p)
        d["routines"] = routines
        d["interior"] = [[c, n] for c, n in d["near"] if f"{u}_{n:04X}" not in names]
        d["near"] = [[c, symbol(n)] for c, n in d["near"] if f"{u}_{n:04X}" in names]
        if u in link["entries"]:
            link["entries"][u] = [symbol(e) for e in link["entries"][u]]
        if "tset" in d:
            d["tset"] = [symbol(o) for o in d["tset"]]
    link["order"] = [units[u] for u in link["order"]]
    for key in ("entries", "sizes", "extra"):
        link[key] = renamed(link[key])
    link["dgrel"] = [[units[u], v] for u, v in link["dgrel"]]
    j["units"] = renamed(j["units"])
    j["objects"] = {v: int(k[2:], 16) for k, v in names.items() if k.startswith("O_")}
    j["longs"] = {v: int(k, 16) for k, v in longs.items()}
    j["init"] = renamed(json.loads((s / "library/init.json").read_text()))
    lib = json.loads((s / "library/library.json").read_text())
    for k in ("pieces", "fix"):
        lib[k] = renamed(lib[k])
    lib["pieces"]["System"][:2] = [[0, 3759, 0]]
    j["imports"] = {
        v: [units[k.split("_")[0]], int(k[-4:], 16)]
        for k, v in names.items()
        if re.fullmatch("RES2[24]_[A-F0-9]{4}", k)
    }
    j["library"] = lib
    dump(out / "manifest.json", j)


if __name__ == "__main__":
    make3(Path(sys.argv[1]))
