{
  # snippet engine; snippets from plugins.friendly-snippets (./default.nix)
  plugins.luasnip = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings.event = "User DeferredUIEnter";
    };
  };
}
