{
  # snippet engine; friendly-snippets provided via extraPlugins in ./default.nix
  plugins.luasnip = {
    enable = true;
    fromVscode = [
      { lazyLoad = true; }
    ];
  };
}
