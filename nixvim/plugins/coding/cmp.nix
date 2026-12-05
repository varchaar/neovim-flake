{
  # lazyvim uses blink-cmp (see lazyvim:plugins.nix); nixvim dropped nvim-cmp
  plugins.blink-cmp = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings.event = "User DeferredUIEnter";
    };
    settings = {
      keymap = {
        preset = "super-tab";
      };
      completion = {
        documentation.auto_show = true;
        list.selection.preselect = false;
      };
    };
  };

  # keep friendly-snippets available for luasnip expansion
  plugins.luasnip = {
    settings = {
      store_selection_keys = "<Tab>";
    };
  };
}
