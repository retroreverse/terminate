# Terminate 3.00

This history reconstructs the DOS terminal program from its distributed executables. The names, Pascal, assembly and comments are modern work. A successful comparison establishes the file contents. It cannot establish the author's names, types or comments.

## Build and verify

Run from the repository root with Python 3, 7-Zip, emu2, TASM 3 and Turbo Pascal 7.01. Install the Python decoder once for this tag.

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
python3 build.py
cmp -s build/out/TERMINAT.EXE build/out/REFERENCE.EXE
sha256sum build/out/TERMINAT.EXE
python3 RECON/test_release.py
```

The expected output is 1,277,398 bytes with SHA-256 `bb8eaee0a2b798aae1e216faa82dc3fae88b06d0b7129af85e17450bb3e0fb71`. Earlier releases are available at `v1.41`, `v1.50` and `v1.51` with their own build instructions.

Set `DEDOS_WORKSPACE` to the directory containing `toolchains/bc30/BIN` and `tools/emu2`. The defaults follow the Dedos workspace. Override the emulator with `EMU2`. Set `TP701` to the directory containing TPC.EXE and TURBO.TPL, normally `~/uhome/DOS/Borland Turbo Pascal 7.01 (3.5-720k)/BP/BIN`. The comparison uses `t3/300TER.ZIP` under `TERMINATE_ARCHIVES` (default `~/uhome/DOS/TERM`). Use `--target FILE` for an extracted release or `--noref` for a digest-only build. Both comparisons require the recorded release digest.

## Native DOS build

Run `BUILD.BAT` at the project root with TASM 3.0 and Turbo Pascal 7.01 on PATH and no existing DOSOUT directory. DOS/STAGE.PAS shortens the two long unit names in the working copies. The batch builds the interface library and compiles all 131 units with their .DRV programs and the required TERMCNST profiles. The application TPUs go in DOSOUT/UNITS.

The DOS batch stops after compilation. Run `python3 build.py` on the host to recompile, perform the byte-exact TPU and overlay link and compare TERMINAT.EXE with the installer.

## Link and provenance

The compiler builds 131 application units separately against interface units (.INT) and small Pascal drivers (.DRV). The linker reads TPC maps and compiled images, locates named symbols, relocates calls and literal pools, and assembles the resident and FBOV images. The 2,448 named blocks include assembler data. Link order, layout, VMT positions and export lists in `src/manifest.json` are release-specific. The two long logical unit names SetupIntl and KeyTables use their eight-character forms in scratch files. Four conditional layouts at the start of TermCnst allow for compiler-generated method tables.

The compiler supplies DOS, Overlay and SYSTEM. The SYSTEM variant uses long integer routines from SYSLONG.ASM and the identification text in SYSTEM.CFG. The manifest includes 32 bytes of unidentified linker residue in an otherwise unused segment. The build opens the comparison file only after writing the executable. No application code comes from the comparison file. Use `-j N` to set parallelism and `--units` for segment details.

`RECON/ARCHIVES.tsv` and `RECON/DIFFS.TSV` record installer provenance and the differences from local installs without publishing private values. Run `python3 RECON/archives.py` with the four local packages and DOSBox Staging to repeat the comparisons. The installed 3.00 file agrees with the installer.

## Source maintenance

Compiler inputs are CP437 with CRLF. The unit and procedure correspondence tables in RECON carry names across releases. SYMBOLS.TSV records shared identifiers for this tag. GLOSSARY.TSV describes the conventions. Many assignments are inferred, including numbered names for less certain data and operations. Several views of a work area can share one address.

Run `python3 RECON/lint.py` to check the inventory, comments, identifiers and named inputs, or use `--record` to refresh SHAPE.TSV after review. Density counts Pascal and assembly including interfaces and drivers. The optional `.venv/bin/python RECON/late.py build/review` migration uses the read-only 3.00 sibling sources, their compiled maps and the verified installer to regenerate the source tree and relocation metadata. The normal build is independent of this migration.
