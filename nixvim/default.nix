{pkgs, ...}: {
  imports = [
    ./config
    ./plugins
  ];
  config = {
    plugins.lsp.enable = true;
    plugins.neo-tree = {
      enable = true;
      settings = {
        close_if_last_window = true;
        buffers.follow_current_file.enabled = true;
        filesystem.follow_current_file.enabled = true;
      };
    };
    plugins.treesitter.enable = true;
  };
}
