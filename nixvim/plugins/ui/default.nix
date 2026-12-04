{
  imports = [
    ./alpha.nix
    ./indent-blankline.nix
    ./bufferline.nix
    ./dressing.nix
    ./lazygit.nix
    ./snacks.nix
  ];

  plugins = {
    noice = {
      enable = true;
      settings = {
        routes = [
        {
          filter = {
            event = "msg_show";
            kind = "";
            find = "written";
            any = [
              {find = "%d+L, %d+B";}
              {find = "; after #%d+";}
              {find = "; before #%d+";}
            ];
          };
          view = "mini";
          opts = {
            skip = true;
          };
        }
      ];
      presets = {
        bottom_search = true;
        command_palette = true;
        long_message_to_split = true;
        inc_rename = false;
        lsp_doc_border = false;
      };
      lsp.override = {
        "vim.lsp.util.convert_input_to_markdown_lines" = true;
        "vim.lsp.util.stylize_markdown" = true;
        "cmp.entry.get_documentation" = true;
      };
      };
    };
    notify = {
      enable = true;
    };
    which-key = {
      enable = true;
      settings = {
        plugins = {
          spelling = {
            enabled = true;
          };
        };
        spec = [
          {
            __unkeyed-1 = "<leader><tab>";
            group = "+tabs";
            icon = " ";
          }
          {
            __unkeyed-1 = "<leader>b";
            group = "+buffer";
            icon = "󰓩 ";
          }
          {
            __unkeyed-1 = "<leader>c";
            group = "+code";
            icon = " ";
          }
          {
            __unkeyed-1 = "<leader>d";
            group = "+debug";
            icon = "󰁯 ";
          }
          {
            __unkeyed-1 = "<leader>f";
            group = "+file/find";
            icon = " ";
          }
          {
            __unkeyed-1 = "<leader>g";
            group = "+git";
            icon = "󰊢 ";
          }
          {
            __unkeyed-1 = "<leader>gh";
            group = "+hunks";
            icon = "󰆨 ";
          }
          {
            __unkeyed-1 = "<leader>q";
            group = "+quit/session";
            icon = " ";
          }
          {
            __unkeyed-1 = "<leader>s";
            group = "+search";
            icon = " ";
          }
          {
            __unkeyed-1 = "<leader>u";
            group = "+ui";
            icon = "󰑴 ";
          }
          {
            __unkeyed-1 = "<leader>w";
            group = "+windows";
            icon = " ";
          }
          {
            __unkeyed-1 = "<leader>x";
            group = "+diagnostics/quickfix";
            icon = " ";
          }
        ];
      };

      # defaults = {
      #   mode = { "n", "v" },
      #   ["g" = { name = "+goto" },
      #   ["gs" = { name = "+surround" },
      #   ["]" = { name = "+next" },
      #   ["[" = { name = "+prev" },
      #   ["<leader><tab>" = { name = "+tabs" },
      #   ["<leader>b" = { name = "+buffer" },
      #   ["<leader>c" = { name = "+code" },
      #   ["<leader>f" = { name = "+file/find" },
      #   ["<leader>g" = { name = "+git" },
      #   ["<leader>gh" = { name = "+hunks" },
      #   ["<leader>q" = { name = "+quit/session" },
      #   ["<leader>s" = { name = "+search" },
      #   ["<leader>u" = { name = "+ui" },
      #   ["<leader>w" = { name = "+windows" },
      #   ["<leader>x" = { name = "+diagnostics/quickfix" },
      # },
    };
    lualine = {
      enable = true;
      settings.globalstatus = true;
    };
  };
}
