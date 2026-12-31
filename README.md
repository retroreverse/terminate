# Terminate for DOS

Six tags follow the terminal program from 1.41 to 5.00. Each tag builds the executable distributed in that release's installer. The Pascal, assembler, identifiers and comments are modern reconstruction work. A binary comparison establishes the executable contents. It cannot establish the author's source text.

| Tag | Bytes | Clean installer SHA-256 |
| --- | ---: | --- |
| `v1.41` | 799,000 | `85d1c4d4642cba322bdf57f49e9da2b7c363b713b7b6b4f24d000c473c58a31b` |
| `v1.50` | 1,074,000 | `3ca7d9e86869c61705043a2c998f02e38e6121a7758031cf9a1f6ca3ff8bf96b` |
| `v1.51` | 1,103,000 | `020551a600b3facbc942f5004316e4284ef4316c063cbb5ac5f3d42e67ae83df` |
| `v3.00` | 1,277,398 | `bb8eaee0a2b798aae1e216faa82dc3fae88b06d0b7129af85e17450bb3e0fb71` |
| `v4.00` | 1,391,761 | `67a5ef5529198f8905ef0f5020e36e03617f7ac38ec914e5159c424a71fb272d` |
| `v5.00` | 1,475,650 | `36788ba5d1bba78cec81654c08f443ffb438ced18a86ceddee81099766bfc21d` |

## Build and verify

Start at the repository root with a clean working tree. Select any tag in the table. The following example builds 5.00 and returns to master.

```sh
set -e
git switch --detach v5.00
python3 build.py
cmp -s build/out/TERMINAT.EXE build/out/REFERENCE.EXE
sha256sum build/out/TERMINAT.EXE
python3 RECON/test_release.py
git switch master
```

The same commands work for the other tags with their prerequisites below. Each build replaces `build/out/`. The default verification extracts the installer payload after writing the executable. Use `--target /path/to/TERMINAT.EXE` for an already extracted release. Both routes check the recorded digest. Tags 1.51, 3.00, 4.00 and 5.00 also accept `--noref` to build using only source, external tools and libraries and verify by digest. Use `-j N` for parallelism and `--units` for link details on those tags.

### External tools and inputs

Use Python 3, emu2 and Turbo Assembler 3.0. The defaults follow the Dedos workspace. Set `DEDOS_WORKSPACE` to the parent of `toolchains/bc30/BIN`, `toolchains/tp700`, `tools/emu2` and `toolkits/` if needed. Override emu2 with `EMU2`. The default archive directory is `~/uhome/DOS/TERM`, configurable with `TERMINATE_ARCHIVES`. 7-Zip extracts the earlier installers. DOSBox Staging extracts 5.00.

| Tag | Installer relative to the archive directory | Toolchain and link |
| --- | --- | --- |
| `v1.41` | `0142TER1.ZIP` | TPC, BP 7 protected-mode IDE, DOSBox Staging, Unix `script` and LZEXE 0.91. Set `T142_TC` to the BP BIN directory. The tag's README describes `TERMINATE_LZEXE` and the emulator defaults. |
| `v1.50` | `t15/OC-TERM1.ZIP` | Turbo Pascal 7.00 with a named TPU linker. |
| `v1.51` | `t151/151TER1.ZIP` | Turbo Pascal 7.00 with a named TPU linker. |
| `v3.00` | `t3/300TER.ZIP` | Turbo Pascal 7.01. Set `TP701` to the directory with TPC.EXE and TURBO.TPL. Install the Python decoder as described below. |
| `v4.00` | `t4/400TER.ZIP` | Turbo Pascal 7.00 and Async Professional 1.12. Set `APRO_SRC` to the parent of FILES1 through FILES5, by default `toolkits/ASYNC-PRO-1.12/src` in the workspace. |
| `v5.00` | `t5/500TER.ZIP` | Turbo Pascal 7.00 and Async Professional 1.12. Set `APRO_SRC` to the parent of FILES1 through FILES5, by default `toolkits/ASYNC-PRO-1.12/src` in the workspace. |

For 3.00 only, run the following once after switching to its tag and before running the build.

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

## Native DOS build

Run `BUILD.BAT` at the project root with TASM 3.0 and Turbo Pascal 7.00 on PATH and no existing DOSOUT directory. DOS/STAGE.PAS shortens the two long unit names in the working copies. The batch compiles SYSLONG and all 157 application parts. Each part gets its own .EXT interface as IMPORTS.PAS and a fresh TPC /B compilation.

The DOS batch stops after compilation. Run `python3 build.py` on the host to recompile, perform the byte-exact TPU and overlay link and compare TERMINAT.EXE with the installer.

## Release provenance

`RECON/ARCHIVES.tsv` records all six installer and installed digests. `RECON/DIFFS.TSV` records the inclusive file offsets and hashes of each differing run. Run `python3 RECON/archives.py` with the complete local archive collection to repeat the package comparisons.

The first two installed copies differ from the distribution in seven Pascal strings each. The 1.51, 3.00 and 4.00 files agree. For 5.00 the same self-extractor occurs in 500TER.ZIP, 500ter.exe and disk1.img. Its executable differs from the installed copy in 236 positions. The clean values are Pascal literals in `src/RELEASEU.PAS`. The tests check every differing run against its installer hash. No build patches those strings into the output file.

## Source and link conventions

The compiler inputs use CP437 and CRLF. Two logical names, SetupIntl and KeyTables, use eight-character DOS filenames. The compiler sees shortened names in its temporary directory. `RECON/UNIT_MAP.TSV`, `UNIT_NAMES.TSV`, `PROC_MATCH.TSV`, `GLOBAL_MAP.TSV`, `APRO_NAMES.TSV` and `GLOSSARY.TSV` record correspondences and naming conventions. `SYMBOLS.TSV` is local to each tag. Names and types are inferred. Less certain operations and storage areas still carry numbered names, and several views can share the same address.

The 3.00 build compiles 131 units with Pascal interface units and drivers. Its linker uses the compiler maps to relocate 2,448 named blocks, including assembler data. The 4.00 build compiles 154 source parts (140 units, 113 overlaid) and the 5.00 build compiles 157 source parts (143 units, 115 overlaid). Each Pascal unit has an accompanying .EXT file with the imports for that compilation. The TPU linker uses the Pascal names in `src/manifest.json` and `src/link.json` to resolve routine and global references. `src/library.json` describes the external library blocks. The linker constructs the MZ header, relocation lists, overlay stubs and FBOV stream. Each of these three releases includes 32 bytes of unidentified linker residue recorded in its layout. Neither build reads application code from the reference.

Run `python3 RECON/lint.py` to check identifiers, comments, declarations and the inventory. The density count includes Pascal, assembler and Pascal interface and driver files. Quoted program data and compiler directives are distinct from comments. Refresh `RECON/SHAPE.TSV` with `--record` after review. Run `python3 RECON/continuity.py` on master with all tags present to check names against the six committed inventories. The optional migration scripts in RECON use read-only sibling inputs. The normal 4.00 and 5.00 builds are independent of those inputs.

## Preservation & Rights Disclaimer

I claim **no ownership, copyright, or rights of any kind** over this software or this reconstructed source code. All rights remain with the original author(s) and rights holder(s).

This full decompilation is shared solely for historical preservation, education, bug fixing, and keeping decades-old software running on modern systems where the original source code is no longer publicly available. With modern LLMs, anyone can already decompile legacy binaries like this on their own—by sharing the finished reconstruction, I hope to save others from repeating the exact same compute-heavy experiments, wasting time, money, and electricity, and driving up power and GPU prices for everyone else.

- **If you are the original rights holder and lost your source code:** You are completely free to take this reconstruction and make it your own.
- **If you are the original rights holder and do not want this code hosted here:** Please contact me and I will gladly remove the reconstructed source code right away. If removed, I will replace it with a deterministic decompiler and script pipeline so that anyone who already owns an original binary can regenerate the code locally without needing an LLM—avoiding the wasted power, money, time, and hardware/energy cost of repeating the work.
