# Terminate 1.42

This is a reconstruction of the DOS terminal program from its distributed executable. The Pascal, assembler, names and comments are modern work. They are not recovered author sources. A successful comparison establishes the contents of the executable. It cannot establish the author's choice of names, types or comments.

## Build and verify

Run these commands from the repository root with Python 3, 7-Zip and the DOS toolchain available.

```sh
python3 build.py
cmp -s build/out/TERMINAT.EXE build/out/REFERENCE.EXE
sha256sum build/out/TERMINAT.EXE
python3 RECON/test_release.py
```

The expected result is 799,000 bytes with SHA-256 `85d1c4d4642cba322bdf57f49e9da2b7c363b713b7b6b4f24d000c473c58a31b`.

The build uses TPC, TASM 3.0, the protected-mode BP IDE, DOSBox Staging, emu2, LZEXE 0.91 and the Unix `script` utility. The default paths follow the Dedos workspace. Set `T142_TC` to the BP 7 BIN directory and `DEDOS_WORKSPACE` to the directory containing `toolchains/bc30` if needed. The known working emu2 and LZEXE are in the read-only sibling `terminate-142/tools/bin`. Override them with `EMU2` and `TERMINATE_LZEXE`. If emu2 exhausts its DOS file search slots, the build retries that TPC command in DOSBox Staging. All temporary files go under `build/`.

The compiler makes interface units first to resolve circular uses. The SYSTEM variant comes from the stock TURBO.TPL with the long integer helpers and copyright field adjusted by `tools/mksystem.py`. BP links the resident program and overlays. Its debug settings and unit names affect unused space in the empty mail overlay, which contains part of the compiler's conditional define table. Changing names can affect the packed result even when instructions stay unchanged.

After packing, the build joins the overlay stream to the resident executable, sets the four release signature bytes and adds 773 trailing bytes. The file before that finishing step is `build/out/UNSTAMPED.EXE`.

## Native DOS build

Run `BUILD.BAT` at the project root with TASM 3.0, Borland Pascal 7.01 (TPC and the protected-mode BP IDE) and LZEXE 0.91 on PATH. Start with no DOSOUT directory. The batch assembles the objects, builds the interfaces with DOS/PASSONE.PAS and recompiles the full units. In BP set Compile, Destination to Disk, press F9 to make TERMINAT.PAS and exit. The batch packs the resident EXE, then appends TERMINAT.OVR with COPY /B.

The native build uses the installed TURBO.TPL and leaves an unstamped program in `DOSOUT/TERMINAT.EXE`. Use `python3 build.py` for the release SYSTEM library, stamp, padding and byte-exact installer comparison. The [LZEXE 0.91 archive](https://bellard.org/lzexe/lzexe91.zip) used for verification contains LZEXE.EXE with SHA-256 `dd953e9d5634327202d18a262767240a67c7cffabd358af364f34a51551af20e`. Other 0.91 editions can produce a different loader.

## Release provenance

The build opens the reference **after** writing the output. The default archive root is `~/uhome/DOS/TERM`, configurable with `TERMINATE_ARCHIVES`. Alternatively, pass `--target /path/to/TERMINAT.EXE` for a previously extracted release. Both paths require the recorded release SHA-256. No executable, installer, compiler, commercial reference source or personal registration data is included.

The release targets come from the self-extracting installers. For 1.42 the outer ZIP says 0142 and the inner installer says 0141. For both early releases the program is in the first volume. The installed copies differ in seven Pascal string payloads. The public distribution values are compiled as string literals in `src/RELEASEU.PAS`. The build never copies code or an overlay from the reference.

`RECON/ARCHIVES.tsv` lists the four package comparisons and both digests. `RECON/DIFFS.TSV` records every differing run, with zero-based inclusive file offsets and hashes of each side. This avoids publishing installed values. Run `python3 RECON/archives.py` with the full local archive collection to repeat the comparisons. This requires DOSBox Staging for the 5.00 installer. Agreement between packages establishes local provenance only.

## Working on the source

The compiler inputs use DOS filenames, CP437 and CRLF. Keep unit names, uses clauses, assembler exports and the named link order in `src/manifest.json` together. `RECON/UNIT_MAP.TSV` and `RECON/PROC_MATCH.TSV` carry names across releases. The tables include proposed later-version matches. `RECON/SYMBOLS.TSV` records this version's shared names and aliases. `RECON/GLOSSARY.TSV` explains the vocabulary.

Names were assigned using call sites, code shapes, strings and available library symbol evidence. Less certain routines and data still use numbered names based on their unit, type or operation. Some work areas have several absolute views. Treat inferred names and comments as working descriptions. The application strings and typed data retain their DOS contents.

`python3 RECON/lint.py` checks identifiers, compiler directives, filenames, comments, manifest entries and the source inventory. It treats quoted application strings and the Pascal and TASM type keyword `byte` as program data or syntax. Run with `--record` after reviewing changes to refresh `RECON/SHAPE.TSV`. Comment density is measured over the entire Pascal and assembler tree.

The normal build needs only the checked-in sources and external tools. For name maintenance, `python3 RECON/humanize.py 1.42 build/review` regenerates source in a fresh directory from the read-only sibling reconstruction and the verified release strings. The optional `RECON/correspondence.py` analysis uses iced-x86 and the four comparison images described in its docstring. It writes proposals under `build/proposals/` so the reviewed tables remain intact.
