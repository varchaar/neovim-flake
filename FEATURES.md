# LazyVim → Nixvim feature checklist

Extracted from branch `lazyvim` (config/lua/**, plugins.nix, runtime.nix).
Each item maps to an enabled nixvim module (or documented `extraPlugins` when no
nixvim module exists). Grep-able module name in parentheses.

## Core / editor behavior
- options (LazyVim option set) — `opts` (nixvim/config/options.nix)
- keymaps (window/buffer/code navigation) — `keymaps` (nixvim/config/keymaps.nix)
- leader key space — `globals.mapleader`
- luaLoader — `luaLoader.enable`

## Coding
- blink-cmp completion engine (lazyvim uses blink) — `plugins.blink-cmp` (coding/cmp.nix)
- luasnip snippets + friendly-snippets (`plugins.friendly-snippets`) — coding/luasnip.nix, coding/default.nix
- mini.pairs / mini.surround (lazyvim mini-surround extra) — `plugins.mini.modules` (coding)
- mini.bufremove — `plugins.mini.modules` (bufferline.nix)
- ts-comments.nvim (treesitter-aware comments) — `plugins.ts-comments` (coding/default.nix)
- nvim-ts-autotag (JSX close-tag) — `plugins.ts-autotag` (coding/default.nix)
- ts-context-commentstring — `plugins.ts-context-commentstring` (coding/default.nix)
- better-escape.nvim — `plugins.better-escape` (coding/better-escape.nix)
- marks.nvim — `plugins.marks` (editor/marks.nix)

## LSP
- LSP core enabled — `plugins.lsp.enable` (lsp/default.nix)
- lua_ls, clangd (lang.clangd extra), nil_ls (nix), tsserver/vtsls, volar (vue),
  eslint, rust-analyzer (lang.rust extra), pyright-style via lsps — `plugins.lsp.servers`
- inc-rename — `plugins.inc-rename`
- trouble.nvim diagnostics (v3 "Trouble <mode> toggle" keymaps) — `plugins.trouble` (lsp/trouble.nix)
- hmts — dropped: crashes on nvim 0.12 treesitter API (`parent` nil) and absent from lazyvim

## Treesitter
- treesitter core — `plugins.treesitter.enable` (nixvim/default.nix)
- treesitter textobjects select/swap/move keymaps — `plugins.treesitter-settings`-free
  keymaps via `plugins.treesitter` (treesitter keymaps file)
- vim-illuminate — `plugins.illuminate` (editor/default.nix)

## Formatting / linting
- conform.nvim formatters (lua, nix, js/ts/vue, rust, json=jq, markdown=markdownlint,
  prettier w/ config-only) — `plugins.conform-nvim` (formatting/conform.nix)

## Git
- gitsigns with hunk keymaps — `plugins.gitsigns` (editor/gitsigns.nix)
- lazygit via `Snacks.lazygit` (parent-nvim file opening) — `plugins.snacks` keymaps (ui/snacks.nix)
- chameleon.nvim (kitty background sync; setup("0.8", "5")) — extraPlugins (ui/chameleon.nix)

## UI
- catppuccin-mocha wavy diagnostic underlines (`lsp_styles.underlines = undercurl`,
  LazyVim colorscheme.lua parity) — config/colorscheme.nix
- dashboard (buttons, header) — `plugins.alpha` theme=dashboard (ui/alpha.nix)
- colorscheme kanagawa (+ dracula/tokyonight/vscode available) — `colorschemes.kanagawa`
- lualine statusline globalstatus — `plugins.lualine`
- bufferline (pin/close/next keymaps, mini.bufremove close) — `plugins.bufferline`
- noice.nvim (presets, routes, lsp override) — `plugins.noice`
- nvim-notify — `plugins.notify`
- which-key (folder labels) — `plugins.which-key`
- dressing.nvim — extraPlugins dressing (ui/dressing.nix; module exists, via extraPlugins)
- snacks.indent guide (dual-guide bug fixed: dropped indent-blankline + mini.indentscope;
  LazyVim core uses only snacks indent when no extra is imported) — ui/snacks.nix
- neo-tree explorer — `plugins.neo-tree` (nixvim/default.nix)
- flash jump — `plugins.flash` (editor/flash.nix)
- snacks picker/navigator alternative: telescope + fzf-native — `plugins.telescope`
  (editor/telescope.nix; lazyvim uses snacks_picker, nixvim uses telescope+fzf)

## Editing / utilities
- yanky.nvim yank ring — `plugins.yanky` (editor/yanky.nix)
- todo-comments — `plugins.todo-comments` (editor/todo-comments.nix)
- persistence.nvim sessions + keymaps — `plugins.persistence` (util/persistence.nix)
- nix-develop — `plugins.nix-develop` (util/nix-develop.nix)
- neorg (notes workspace, concealer, tangle, export, dirman) — `plugins.neorg` (neorg.nix)

## Batch 2 parity (lazyvim behavior matching)
- lazy loading via `plugins.lz-n` with per-plugin `lazyLoad.settings` triggers
  (VeryLazy→"User DeferredUIEnter", LazyFile→BufReadPre, cmd triggers for
  trouble/grug-far/todo-comments/conform); telescope stays eager (fzf-native dep)
  — lazy-loading.nix + per-plugin files
- grug-far search & replace (`<leader>sr`, transient, filetype prefill) — `plugins.grug-far` (editor/grug-far.nix)
- nvim-web-devicons colored file icons — `plugins.web-devicons` (ui/web-devicons.nix)
- snacks picker keymaps (`, / <space> fb fB ff fF fc fg fr fR fp gd gs gS sb sB sg sG sw sW s" s/ sa sc sC sd sD sh sH si sj sk sl sm sM sR sq su sp uC ? <c-w><space> ` . ; E) — ui/snacks.nix (lazyvim snacks_picker extra)
- Snacks.toggle u-keys (ud ul uw us uc uA uT ub uD ua ug uS uh ui uI uZ uz wm qq) + git picker keys (gL gl gf gb gB gY) — ui/snacks.nix (LazyVim keymaps.lua parity)
- lualine sections (mode/branch/diagnostics/diff/progress/location + ruler=false) — ui/default.nix
- which-key `preset = "helix"` + LazyVim spec (groups without + prefix, expand/proxy) — ui/default.nix
- LazyVim core keymaps (j/k gj-gj, C-arrows resize, A-j/k move lines, n/N smarter, C-s save, <leader>K keywordprg, gco/gcO, <leader>ur, cd, ]d/[d, [q/]q, <leader>bi, <leader>bb) — config/keymaps.nix
- bufferline offset `snacks_layout_box` (lazyvim ui.lua parity) — ui/bufferline.nix

## Runtime tools
- ripgrep, fd, lazygit, stylua, alejandra, prettierd, rustfmt, jq — `extraPackages` / pkgs
- mason disabled → servers provided by nix — (implicit; no mason modules enabled)

## Not replicated (no nixvim equivalent, niche)
- codesettings.nvim (vscode settings loader) — skipped, requires vscode-specific
  workflows; no nixvim module.
- chameleon.nvim (terminal bg theme swap) — skipped; colorscheme handled by
  colorschemes.kanagawa.
- pokemon.nvim header/pokedex — skipped; pokemon-vim absent from vimPlugins, static dashboard used.
