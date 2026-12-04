# UI comparison tests

Compares the **nixvim** config (this branch) against the **lazyvim** config by
driving real terminal sessions (tmux) with scripted keystrokes and diffing the
captured text grids against committed references. One ref per config+case:
`tests/screenshots/{nixvim,lazyvim}-<case>.txt`.

## Why tmux and not mini.test
The nixpkgs wrappers inject their config via `--cmd`/`VIMINIT`; mini.test's
mandated `--clean` drops that config (verified: `mapleader=nil`, packpath
absent), so only a real pty running the wrapper binary exercises the actual UI.

## Layout
- `tests/cases.sh` — scenario data table: `name|pre|keys`
  - `pre`: empty = startup | `fixture` = open `tests/fixtures/sample.lua`
  - `keys`: `;`-separated tokens; `l:foo` = literal text, `Space`/`C-w`/`e` = named keys
- `tests/run.sh` — runner (modes: `shot`, `test`, `report`)
- `tests/fixtures/sample.lua` — stable fixture (no diagnostics → no async noise)
- `tests/fixtures/sample.txt` — LSP-free fixture for the completion popup case
- `tests/screenshots/` — committed references
- `Makefile` — targets

## Commands
- `make test` — compare all cases against refs (exit 0 = green)
- `make test-file CASE=whichkey` — single case
- `make test-update` — regenerate all refs
- `make shot` / `make report` — capture / write `tests/screenshots/REPORT.md` (side-by-side)

## Isolation
- Fresh tmux session per shot; `tmux kill-session` between cases
- Per-config `XDG_{DATA,STATE,CACHE}_HOME` (nixvim's swap can't leak into lazyvim)
- `--cmd 'set noswapfile'`; `GIT_DIR`/`GIT_WORK_TREE` unset; `TERM=xterm-256color`; `LANG=C.UTF-8`
- Sessions run with cwd = `$TMP/fixtures` (isolated non-git dir containing only
  `sample.lua`) so telescope/snacks pickers and the explorer header are deterministic
- `settle()` waits (predicate, not blind sleep) until any LSP progress spinner finishes

## Masked lines (R5) — and why
- `all`: clock (`[MASKED-TIME]`) — lualine renders wall time
- `all`: `/tmp/tmp.XXXX` → `[TMPDIR]` — trouble/picker popups echo the session path
- `sr`: statusline row → `[MASKED-SR-SL]` — pending-key echo ("s") lingers variably after grug-far opens
- `all`: load-time footer (`[MASKED-FOOTER]`) — lazyvim prints plugin load progress with variable width
- `all`: transient `Loading workspace`/`Progress` lines — lua_ls attach timing differs per config
- `explorer`: lines cropped to first 40 columns (explorer box) — the preview pane's border height animates as the preview buffer loads
- `dashboard`: header before the first "Find file" → `[MASKED-HEADER]` — pokemon art is random
- `whichkey`: text left of the first `➜` stripped — the header row above the popup (pokemon + buttons) is random
- fixture dir is non-git → gitsigns renders no signs → stable sign column

## Adding a scenario
Add one line to `CASES` in `tests/cases.sh`, then `make test-update` and
`make test`. Keep names short/unique. Mask any new volatile line in `mask()`
with a comment naming the reason; prefer `grep -v` of the exact unstable line.

## Validity
References are valid for the committed `flake.lock` and Neovim 0.12.6 (nixvim's
nixpkgs). A nixvim bump or nvim upgrade ⇒ regenerate refs in the same commit.
`vim.version()`: 0.12.6 (both configs).
