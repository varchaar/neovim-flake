{pkgs, ...}: {
  # no nixvim module for neorg; plugin + setup mirrors lazyvim config
  extraPlugins = [
    pkgs.vimPlugins.neorg
  ];

  extraConfigLua = ''
    require("neorg").setup({
      load = {
        ["core.defaults"] = {},
        ["core.concealer"] = {},
        ["core.tangle"] = {},
        ["core.export"] = {},
        ["core.export.markdown"] = {},
        ["core.dirman"] = {
          config = {
            workspaces = {
              notes = "~/notes",
            },
          },
        },
      },
    })
  '';
}
