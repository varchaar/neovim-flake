{
  imports = [
    ./alpha.nix
    ./bufferline.nix
    ./chameleon.nix
    ./dressing.nix
    ./snacks.nix
    ./web-devicons.nix
  ];

  plugins = {
    noice = {
      enable = true;
      lazyLoad = {
        enable = true;
        settings.event = "User DeferredUIEnter";
      };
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
      lazyLoad = {
        enable = true;
        settings.event = "User DeferredUIEnter";
      };
      settings = {
        preset = {
          __raw = ''
            "helix"
          '';
        };
        defaults = {};
        spec = [
          {
            mode = [
              "n"
              "x"
            ];
            __unkeyed-1 = {
              __unkeyed-1 = "<leader><tab>";
              group = "tabs";
            };
            __unkeyed-2 = {
              __unkeyed-1 = "<leader>c";
              group = "code";
            };
            __unkeyed-3 = {
              __unkeyed-1 = "<leader>d";
              group = "debug";
            };
            __unkeyed-4 = {
              __unkeyed-1 = "<leader>dp";
              group = "profiler";
            };
            __unkeyed-5 = {
              __unkeyed-1 = "<leader>f";
              group = "file/find";
            };
            __unkeyed-6 = {
              __unkeyed-1 = "<leader>g";
              group = "git";
            };
            __unkeyed-7 = {
              __unkeyed-1 = "<leader>gh";
              group = "hunks";
            };
            __unkeyed-8 = {
              __unkeyed-1 = "<leader>q";
              group = "quit/session";
            };
            __unkeyed-9 = {
              __unkeyed-1 = "<leader>s";
              group = "search";
            };
            __unkeyed-10 = {
              __unkeyed-1 = "<leader>u";
              group = "ui";
            };
            __unkeyed-11 = {
              __unkeyed-1 = "<leader>x";
              group = "diagnostics/quickfix";
            };
            __unkeyed-12 = {
              __unkeyed-1 = "[";
              group = "prev";
            };
            __unkeyed-13 = {
              __unkeyed-1 = "]";
              group = "next";
            };
            __unkeyed-14 = {
              __unkeyed-1 = "g";
              group = "goto";
            };
            __unkeyed-15 = {
              __unkeyed-1 = "gs";
              group = "surround";
            };
            __unkeyed-16 = {
              __unkeyed-1 = "z";
              group = "fold";
            };
            __unkeyed-17 = {
              __unkeyed-1 = "<leader>b";
              group = "buffer";
              expand.__raw = ''
                function()
                  return require("which-key.extras").expand.buf()
                end
              '';
            };
            __unkeyed-18 = {
              __unkeyed-1 = "<leader>w";
              group = "windows";
              proxy = "<c-w>";
              expand.__raw = ''
                function()
                  return require("which-key.extras").expand.win()
                end
              '';
            };
            __unkeyed-19 = {
              __unkeyed-1 = "gx";
              desc = "Open with system app";
            };
          }
        ];
      };
    };
    lualine = {
      enable = true;
      lazyLoad = {
        enable = true;
        settings.event = "User DeferredUIEnter";
      };
      settings = {
        globalstatus = true;
        # LazyVim ui.lua parity: their setup sets laststatus via lualine_laststatus and
        # these sections (mode/branch/diagnostics/progress/location).
        options = {
          icons_enabled = true;
          component_separators = "|";
          section_separators = "";
          disabled_filetypes = {
            winbar = [
              "snacks_picker"
              "snacks_notif"
            ];
          };
        };
        sections = {
          lualine_a = [ "mode" ];
          lualine_b = [ "branch" ];
          lualine_c = [ "diagnostics" ];
          lualine_x = [ "diff" ];
          lualine_y = [ "progress" ];
          lualine_z = [ "location" ];
        };
        tabline = { };
      };
    };
  };
}
