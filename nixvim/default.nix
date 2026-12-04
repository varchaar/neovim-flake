{pkgs, ...}: {
  imports = [
    ./config
    ./plugins
  ];
  config = {
    plugins.lsp.enable = true;
    plugins.treesitter.enable = true;
  };
}
