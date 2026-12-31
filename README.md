# Terminate 1.51

Source reconstruction of Terminate 1.51 for DOS. All Pascal source, assembly modules, identifiers and comments are modern reconstruction work. A binary comparison establishes the executable contents. It cannot establish the author's source text.

## Build and verify

```sh
set -e
python3 build.py --noref
sha256sum build/out/TERMINAT.EXE
python3 RECON/test_release.py
```

The expected result is 1,103,000 bytes with SHA-256 `020551a600b3facbc942f5004316e4284ef4316c063cbb5ac5f3d42e67ae83df`.

The 1.51 build uses Turbo Pascal 7.00, TASM 3.0 and emu2. The default paths follow the Dedos workspace. Set `DEDOS_WORKSPACE` to the directory containing `toolchains/tp700`, `toolchains/bc30/BIN` and `tools/emu2`. Override the emulator with `EMU2`. All temporary files go under `build/`. Use `-j N` to set compiler parallelism, `--units` to show the segment breakdown, `--target /path/to/TERMINAT.EXE` to compare against an extracted release, or `--noref` to verify by digest.

The build compiles interface units first to resolve circular uses. The Python linker reads the resulting TPU files, selects the required library blocks and builds the MZ resident image, overlay stubs, FBOV stream and fixup tables. The SYSTEM variant uses the stock TURBO.TPL with the long integer routines from `src/SYSLONG.ASM` and text from `src/SYSTEM.CFG`. The release trailer is EBh followed by 608 zeroes.

The manifest identifies each routine by its Pascal name. Its numeric values check the layout against the release. The linker resolves the main program's calls using the names in the compiler map and the locations of the compiled routines. It fails if the layout changes. The link covers 112 application units and 1,943 named routine entries. Initializers are tracked separately.

For the earlier releases see tags `v1.41` (799,000 bytes, SHA-256 `85d1c4d4642cba322bdf57f49e9da2b7c363b713b7b6b4f24d000c473c58a31b`) and `v1.50` (1,074,000 bytes, SHA-256 `3ca7d9e86869c61705043a2c998f02e38e6121a7758031cf9a1f6ca3ff8bf96b`).

## Native DOS build

Run `BUILD.BAT` at the project root with TASM 3.0 and Turbo Pascal 7.00 on PATH and no existing DOSOUT directory. The first TPC pass compiles the interfaces produced by DOS/PASSONE.PAS. The second compiles all 112 application units and SYSLONG against those interfaces.

The DOS batch stops after compilation. Run `python3 build.py` on the host to recompile, perform the byte-exact TPU and overlay link and verify TERMINAT.EXE.

## Working on the source

The compiler inputs use DOS filenames, CP437 and CRLF. Keep unit names, uses clauses, assembler exports and the named link order in `src/manifest.json` together. `RECON/UNIT_MAP.TSV`, `RECON/PROC_MATCH.TSV` and `RECON/GLOBAL_MAP.TSV` carry names across releases. `RECON/SYMBOLS.TSV` records this version's shared names and aliases. `RECON/GLOSSARY.TSV` explains the vocabulary.

`python3 RECON/lint.py` checks identifiers, compiler directives, filenames, comments, manifest entries and the source inventory. Run with `--record` after reviewing changes to refresh `RECON/SHAPE.TSV`.
