{
  plugins.grug-far = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings.cmd = [
        "GrugFar"
        "GrugFarWithin"
      ];
    };
    settings.headerMaxWidth = 80;
  };

  # lazyvim parity: transient grug-far with filetype prefill
  keymaps = [
    {
      mode = [
        "n"
        "x"
      ];
      key = "<leader>sr";
      action = {
        __raw = ''
          function()
            local grug = require("grug-far")
            local ext = vim.bo.buftype == "" and vim.fn.expand("%:e")
            grug.open({
              transient = true,
              prefills = {
                filesFilter = ext and ext ~= "" and "*." .. ext or nil,
              },
            })
          end
        '';
      };
      options.desc = "Search and Replace";
    }
  ];
}
