{
  colorschemes.catppuccin = {
    enable = true;
    settings = {
      flavour = "mocha";
      term_colors = true;
      # LazyVim colorscheme.lua parity: wavy underlines for diagnostics
      lsp_styles.underlines = {
        errors = [ "undercurl" ];
        hints = [ "undercurl" ];
        warnings = [ "undercurl" ];
        information = [ "undercurl" ];
      };
    };
  };
}
