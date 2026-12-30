# Terminate 1.50

This is a reconstruction of the DOS terminal program from its distributed executable. The Pascal, assembler, names and comments are modern work. They are not recovered author sources. A successful comparison establishes the contents of the executable. It cannot establish the author's choice of names, types or comments.

## Build and verify

Run these commands from the repository root with Python 3, 7-Zip and the DOS toolchain available.

```sh
python3 build.py
cmp -s build/out/TERMINAT.EXE build/out/REFERENCE.EXE
sha256sum build/out/TERMINAT.EXE
python3 RECON/test_release.py
```

The expected result is 1,074,000 bytes with SHA-256 `3ca7d9e86869c61705043a2c998f02e38e6121a7758031cf9a1f6ca3ff8bf96b`.

The 1.50 build uses Turbo Pascal 7.00, TASM 3.0 and emu2. The default paths follow the Dedos workspace. Set `DEDOS_WORKSPACE` to the directory containing `toolchains/tp700`, `toolchains/bc30/BIN` and `tools/emu2`. Override the emulator with `EMU2`. All temporary files go under `build/`. Use `-j N` to set compiler parallelism and `--units` to show the segment breakdown.

The build compiles interface units first to resolve circular uses. The Python linker reads the resulting TPU files, selects the required library blocks and builds the MZ resident image, overlay stubs, FBOV stream and fixup tables. The SYSTEM variant uses the stock TURBO.TPL with the long integer routines from `src/SYSLONG.ASM` and text from `src/SYSTEM.CFG`. The release trailer is 8Bh followed by 355 zeroes.

The manifest identifies each routine by its Pascal name. Its numeric values check the layout against the release. The linker resolves the main program's calls using the names in the compiler map and the locations of the compiled routines. It fails if the layout changes. The link covers 109 application units and 1,898 named routine entries. Initializers are tracked separately.

For the earlier BP IDE and LZEXE build see tag `v1.42`. Its matching release is 799,000 bytes with SHA-256 `85d1c4d4642cba322bdf57f49e9da2b7c363b713b7b6b4f24d000c473c58a31b`.

## Native DOS build

Run `BUILD.BAT` at the project root with TASM 3.0 and Turbo Pascal 7.00 on PATH and no existing DOSOUT directory. The first TPC pass compiles the interfaces produced by DOS/PASSONE.PAS. The second compiles all 109 application units and SYSLONG against those interfaces.

The DOS batch stops after compilation. Run `python3 build.py` on the host to recompile, perform the byte-exact TPU and overlay link and compare TERMINAT.EXE with the installer.

## Release provenance

The build opens the reference **after** writing the output. The default archive root is `~/uhome/DOS/TERM`, configurable with `TERMINATE_ARCHIVES`. Alternatively, pass `--target /path/to/TERMINAT.EXE` for a previously extracted release. Both paths require the recorded release SHA-256. No executable, installer, compiler, commercial reference source or personal registration data is included.

The release targets come from the self-extracting installers. For 1.42 the outer ZIP says 0142 and the inner installer says 0141. For both early releases the program is in the first volume. The installed copies differ in seven Pascal string payloads. The public distribution values are compiled as string literals in `src/RELEASEU.PAS`. The build never copies code or an overlay from the reference.

`RECON/ARCHIVES.tsv` lists the four package comparisons and both digests. `RECON/DIFFS.TSV` records every differing run, with zero-based inclusive file offsets and hashes of each side. This avoids publishing installed values. Run `python3 RECON/archives.py` with the full local archive collection to repeat the comparisons. This requires DOSBox Staging for the 5.00 installer. Agreement between packages establishes local provenance only.

## Working on the source

The compiler inputs use DOS filenames, CP437 and CRLF. Keep unit names, uses clauses, assembler exports and the named link order in `src/manifest.json` together. `RECON/UNIT_MAP.TSV` and `RECON/PROC_MATCH.TSV` carry names across releases. The tables include proposed later-version matches. `RECON/SYMBOLS.TSV` records this version's shared names and aliases. `RECON/GLOSSARY.TSV` explains the vocabulary.

Names were assigned using call sites, code shapes, strings and available library symbol evidence. Less certain routines and data still use numbered names based on their unit, type or operation. Some work areas have several absolute views. Treat inferred names and comments as working descriptions. The application strings and typed data retain their DOS contents.

`python3 RECON/lint.py` checks identifiers, compiler directives, filenames, comments, manifest entries and the source inventory. It treats quoted application strings and the Pascal and TASM type keyword `byte` as program data or syntax. Run with `--record` after reviewing changes to refresh `RECON/SHAPE.TSV`. Comment density is measured over the entire Pascal and assembler tree.

The normal build needs only the checked-in sources and external tools. For name maintenance, `python3 RECON/humanize.py 1.50 build/review` regenerates source in a fresh directory from the read-only sibling reconstruction and the verified release strings. The optional `RECON/correspondence.py` analysis uses iced-x86 and the four comparison images described in its docstring. It writes proposals under `build/proposals/` so the reviewed tables remain intact.
