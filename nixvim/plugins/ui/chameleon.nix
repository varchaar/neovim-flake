{
  pkgs,
  ...
}: {
  extraPlugins = [
    pkgs.neovimPlugins.chameleon-nvim
  ];

  # lazyvim colorscheme.lua parity: setup("0.8", "5") = original kitty opacity/padding
  extraConfigLua = ''
    require("chameleon").setup("0.8", "5")
  '';
}
