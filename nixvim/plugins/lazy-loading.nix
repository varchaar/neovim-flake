{
  # Lazy loading provider (LazyVim-style). Per-plugin cmd/event triggers live
  # next to each plugin's own settings via `lazyLoad.settings` (routed to lz-n).
  # plugins.lazy was tried first: its rtp reset breaks module-managed plugins.
  plugins.lz-n.enable = true;

  # require("x") packadds from pack/opt (needed by __raw keymaps like
  # <leader>sr -> require("grug-far") and which-key expand functions)
  plugins.lzn-auto-require.enable = true;
}
