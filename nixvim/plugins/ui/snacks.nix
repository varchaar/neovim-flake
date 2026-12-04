{
  plugins.snacks = {
    enable = true;
    settings = {
      explorer = {
        replace_netrw = true;
      };
      image.enabled = true;
      indent = {
        enabled = false;
      };
      input.enabled = true;
      notifier = {
        enabled = true;
        timeout = 3000;
      };
      scope.enabled = true;
      scroll.enabled = true;
      statuscolumn = {
        enabled = false;
      };
      words.enabled = true;
      picker = {
        sources = {
          noice = {
            confirm = {
              __raw = ''
                { "yank", "close" }
              '';
            };
          };
        };
      };
    };
  };

  # lazyvim parity (snacks_picker extra): all fuzzy keys go through Snacks.picker
  keymaps = [
    {
      mode = "n";
      key = "<leader>,";
      action = {
        __raw = ''
          function() require("snacks").picker.buffers() end
        '';
      };
      options.desc = "Buffers";
    }
    {
      mode = "n";
      key = "<leader>/";
      action = {
        __raw = ''
          function() require("snacks").picker.grep() end
        '';
      };
      options.desc = "Grep (Root Dir)";
    }
    {
      mode = "n";
      key = "<leader><space>";
      action = {
        __raw = ''
          function() require("snacks").picker.files() end
        '';
      };
      options.desc = "Find Files (Root Dir)";
    }
    {
      mode = "n";
      key = "<leader>fb";
      action = {
        __raw = ''
          function() require("snacks").picker.buffers() end
        '';
      };
      options.desc = "Buffers";
    }
    {
      mode = "n";
      key = "<leader>ff";
      action = {
        __raw = ''
          function() require("snacks").picker.files() end
        '';
      };
      options.desc = "Find Files (Root Dir)";
    }
    {
      mode = "n";
      key = "<leader>fF";
      action = {
        __raw = ''
          function() require("snacks").picker.files({ root = false }) end
        '';
      };
      options.desc = "Find Files (cwd)";
    }
    {
      mode = "n";
      key = "<leader>fr";
      action = {
        __raw = ''
          function() require("snacks").picker.recent() end
        '';
      };
      options.desc = "Recent";
    }
    {
      mode = "n";
      key = "<leader>sb";
      action = {
        __raw = ''
          function() require("snacks").picker.lines() end
        '';
      };
      options.desc = "Buffer Lines";
    }
    {
      mode = "n";
      key = "<leader>sg";
      action = {
        __raw = ''
          function() require("snacks").picker.grep() end
        '';
      };
      options.desc = "Grep (Root Dir)";
    }
    {
      mode = "n";
      key = "<leader>sw";
      action = {
        __raw = ''
          function() require("snacks").picker.grep_word() end
        '';
      };
      options.desc = "Visual selection or word (Root Dir)";
    }
    {
      mode = "n";
      key = "<leader>?";
      action = {
        __raw = ''
          function() require("which-key").show({ global = false }) end
        '';
      };
      options.desc = "Buffer Keymaps (which-key)";
    }
  ];
}
