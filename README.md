# DEBUGX-TASM Automation

[![AutoHotkey](https://img.shields.io/badge/AutoHotkey-script-334455?style=flat-square)](https://www.autohotkey.com/)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue?style=flat-square)](LICENSE)

AutoHotkey macro scripts and x86 16-bit `.COM` assembly example (`tasm.asm`) automating **DOSBox** and **Turbo Assembler (TASM)** workflows.

## Files
- `tasm.ahk` — Hotkey macro (`F2`) that mounts the TASM `BIN` directory inside DOSBox (`^Esc` reloads script).
- `tugas 6.ahk` — Additional DOSBox/TASM automation script.
- `tasm.asm` — Sample DOS `int 21h` string-output program.
- `TASM.MAP` / `TASM.OBJ` — Assembler build artifacts.

> **Note:** Update the hardcoded local Windows drive path inside `.ahk` scripts to match your own DOSBox/TASM directory before running.

## License

MIT — see [LICENSE](LICENSE).
