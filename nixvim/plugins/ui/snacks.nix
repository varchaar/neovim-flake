{
  pkgs,
  ...
}: {
  extraPackages = with pkgs; [
    ripgrep
    fd
    lazygit
  ];

  plugins.snacks = {
    enable = true;
    settings = {
      explorer = {
        replace_netrw = true;
      };
      image.enabled = true;
      indent = {
        enabled = true;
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

  # lazyvim parity (snacks_picker extra + editor.lua): all fuzzy/search keys go through Snacks.picker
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
      key = "<leader>n";
      action = {
        __raw = ''
          function() require("snacks").picker.notifications() end
        '';
      };
      options.desc = "Notification History";
    }
    {
      mode = "n";
      key = "<leader>:";
      action = {
        __raw = ''
          function() require("snacks").picker.command_history() end
        '';
      };
      options.desc = "Command History";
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
      key = "<leader>fB";
      action = {
        __raw = ''
          function() require("snacks").picker.buffers({ hidden = true, nofile = true }) end
        '';
      };
      options.desc = "Buffers (all)";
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
      key = "<leader>fc";
      action = {
        __raw = ''
          function()
            require("snacks").picker.files({ cwd = vim.fn.stdpath("config") })
          end
        '';
      };
      options.desc = "Find Config File";
    }
    {
      mode = "n";
      key = "<leader>fg";
      action = {
        __raw = ''
          function() require("snacks").picker.git_files() end
        '';
      };
      options.desc = "Find Files (git-files)";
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
      key = "<leader>fR";
      action = {
        __raw = ''
          function() require("snacks").picker.recent({ filter = { cwd = true } }) end
        '';
      };
      options.desc = "Recent (cwd)";
    }
    {
      mode = "n";
      key = "<leader>fp";
      action = {
        __raw = ''
          function() require("snacks").picker.projects() end
        '';
      };
      options.desc = "Projects";
    }
    {
      mode = "n";
      key = "<leader>gd";
      action = {
        __raw = ''
          function() require("snacks").picker.git_diff() end
        '';
      };
      options.desc = "Git Diff (hunks)";
    }
    {
      mode = "n";
      key = "<leader>gs";
      action = {
        __raw = ''
          function() require("snacks").picker.git_status() end
        '';
      };
      options.desc = "Git Status";
    }
    {
      mode = "n";
      key = "<leader>gS";
      action = {
        __raw = ''
          function() require("snacks").picker.git_stash() end
        '';
      };
      options.desc = "Git Stash";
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
      key = "<leader>sB";
      action = {
        __raw = ''
          function() require("snacks").picker.grep_buffers() end
        '';
      };
      options.desc = "Grep Open Buffers";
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
      key = "<leader>sG";
      action = {
        __raw = ''
          function() require("snacks").picker.grep({ root = false }) end
        '';
      };
      options.desc = "Grep (cwd)";
    }
    {
      mode = [
        "n"
        "x"
      ];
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
      key = "<leader>sW";
      action = {
        __raw = ''
          function() require("snacks").picker.grep_word({ root = false }) end
        '';
      };
      options.desc = "Visual selection or word (cwd)";
    }
    {
      mode = "n";
      key = "<leader>s\"";
      action = {
        __raw = ''
          function() require("snacks").picker.registers() end
        '';
      };
      options.desc = "Registers";
    }
    {
      mode = "n";
      key = "<leader>s/";
      action = {
        __raw = ''
          function() require("snacks").picker.search_history() end
        '';
      };
      options.desc = "Search History";
    }
    {
      mode = "n";
      key = "<leader>sa";
      action = {
        __raw = ''
          function() require("snacks").picker.autocmds() end
        '';
      };
      options.desc = "Autocmds";
    }
    {
      mode = "n";
      key = "<leader>sc";
      action = {
        __raw = ''
          function() require("snacks").picker.command_history() end
        '';
      };
      options.desc = "Command History";
    }
    {
      mode = "n";
      key = "<leader>sC";
      action = {
        __raw = ''
          function() require("snacks").picker.commands() end
        '';
      };
      options.desc = "Commands";
    }
    {
      mode = "n";
      key = "<leader>sd";
      action = {
        __raw = ''
          function() require("snacks").picker.diagnostics() end
        '';
      };
      options.desc = "Diagnostics";
    }
    {
      mode = "n";
      key = "<leader>sD";
      action = {
        __raw = ''
          function() require("snacks").picker.diagnostics_buffer() end
        '';
      };
      options.desc = "Buffer Diagnostics";
    }
    {
      mode = "n";
      key = "<leader>sh";
      action = {
        __raw = ''
          function() require("snacks").picker.help() end
        '';
      };
      options.desc = "Help Pages";
    }
    {
      mode = "n";
      key = "<leader>sH";
      action = {
        __raw = ''
          function() require("snacks").picker.highlights() end
        '';
      };
      options.desc = "Highlights";
    }
    {
      mode = "n";
      key = "<leader>si";
      action = {
        __raw = ''
          function() require("snacks").picker.icons() end
        '';
      };
      options.desc = "Icons";
    }
    {
      mode = "n";
      key = "<leader>sj";
      action = {
        __raw = ''
          function() require("snacks").picker.jumps() end
        '';
      };
      options.desc = "Jumps";
    }
    {
      mode = "n";
      key = "<leader>sk";
      action = {
        __raw = ''
          function() require("snacks").picker.keymaps() end
        '';
      };
      options.desc = "Keymaps";
    }
    {
      mode = "n";
      key = "<leader>sl";
      action = {
        __raw = ''
          function() require("snacks").picker.loclist() end
        '';
      };
      options.desc = "Location List";
    }
    {
      mode = "n";
      key = "<leader>sm";
      action = {
        __raw = ''
          function() require("snacks").picker.marks() end
        '';
      };
      options.desc = "Marks";
    }
    {
      mode = "n";
      key = "<leader>sM";
      action = {
        __raw = ''
          function() require("snacks").picker.man() end
        '';
      };
      options.desc = "Man Pages";
    }
    {
      mode = "n";
      key = "<leader>sR";
      action = {
        __raw = ''
          function() require("snacks").picker.resume() end
        '';
      };
      options.desc = "Resume";
    }
    {
      mode = "n";
      key = "<leader>sq";
      action = {
        __raw = ''
          function() require("snacks").picker.qflist() end
        '';
      };
      options.desc = "Quickfix List";
    }
    {
      mode = "n";
      key = "<leader>su";
      action = {
        __raw = ''
          function() require("snacks").picker.undo() end
        '';
      };
      options.desc = "Undotree";
    }
    {
      mode = "n";
      key = "<leader>sp";
      action = {
        __raw = ''
          function() require("snacks").picker.lazy() end
        '';
      };
      options.desc = "Search for Plugin Spec";
    }
    {
      mode = "n";
      key = "<leader>uC";
      action = {
        __raw = ''
          function() require("snacks").picker.colorschemes() end
        '';
      };
      options.desc = "Colorschemes";
    }
    {
      mode = "n";
      key = "<leader>.";
      action = {
        __raw = ''
          function() require("snacks").picker.scratch() end
        '';
      };
      options.desc = "Select Scratch Buffer";
    }
    {
      mode = "n";
      key = "<leader>;";
      action = {
        __raw = ''
          function() require("snacks").terminal() end
        '';
      };
      options.desc = "Toggle Terminal";
    }
    # --- LazyVim toggle options (config/keymaps.lua parity) ---
    {
      mode = "n";
      key = "<leader>ud";
      action = {
        __raw = ''
          function() Snacks.toggle.diagnostics():toggle() end
        '';
      };
      options.desc = "Toggle Diagnostics";
    }
    {
      mode = "n";
      key = "<leader>ul";
      action = {
        __raw = ''
          function() Snacks.toggle.line_number():toggle() end
        '';
      };
      options.desc = "Toggle Line Number";
    }
    {
      mode = "n";
      key = "<leader>uw";
      action = {
        __raw = ''
          function() Snacks.toggle.option("wrap", { name = "Wrap" }):toggle() end
        '';
      };
      options.desc = "Toggle Wrap";
    }
    {
      mode = "n";
      key = "<leader>us";
      action = {
        __raw = ''
          function() Snacks.toggle.option("spell", { name = "Spelling" }):toggle() end
        '';
      };
      options.desc = "Toggle Spelling";
    }
    {
      mode = "n";
      key = "<leader>uc";
      action = {
        __raw = ''
          function()
            Snacks.toggle.option("conceallevel", {
              off = 0,
              on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2,
              name = "Conceal Level",
            }):toggle()
          end
        '';
      };
      options.desc = "Toggle Conceal Level";
    }
    {
      mode = "n";
      key = "<leader>uA";
      action = {
        __raw = ''
          function()
            Snacks.toggle.option("showtabline", {
              off = 0,
              on = vim.o.showtabline > 0 and vim.o.showtabline or 2,
              name = "Tabline",
            }):toggle()
          end
        '';
      };
      options.desc = "Toggle Tabline";
    }
    {
      mode = "n";
      key = "<leader>uT";
      action = {
        __raw = ''
          function() Snacks.toggle.treesitter():toggle() end
        '';
      };
      options.desc = "Toggle Diagnostics with Treesitter";
    }
    {
      mode = "n";
      key = "<leader>ub";
      action = {
        __raw = ''
          function()
            Snacks.toggle.option("background", {
              off = "light",
              on = "dark",
              name = "Dark Background",
            }):toggle()
          end
        '';
      };
      options.desc = "Toggle Dark Background";
    }
    {
      mode = "n";
      key = "<leader>uD";
      action = {
        __raw = ''
          function() Snacks.toggle.dim():toggle() end
        '';
      };
      options.desc = "Toggle Dim";
    }
    {
      mode = "n";
      key = "<leader>ua";
      action = {
        __raw = ''
          function() Snacks.toggle.animate():toggle() end
        '';
      };
      options.desc = "Toggle Animation";
    }
    {
      mode = "n";
      key = "<leader>ug";
      action = {
        __raw = ''
          function() Snacks.toggle.indent():toggle() end
        '';
      };
      options.desc = "Toggle Indent Guidestyle";
    }
    {
      mode = "n";
      key = "<leader>uS";
      action = {
        __raw = ''
          function() Snacks.toggle.scroll():toggle() end
        '';
      };
      options.desc = "Toggle Smooth Scroll";
    }
    {
      mode = "n";
      key = "<leader>uh";
      action = {
        __raw = ''
          function() Snacks.toggle.inlay_hints():toggle() end
        '';
      };
      options.desc = "Toggle Virtual Text";
    }
    {
      mode = "n";
      key = "<leader>ui";
      action = {
        __raw = ''
          function() vim.show_pos() end
        '';
      };
      options.desc = "Inspect Position";
    }
    {
      mode = "n";
      key = "<leader>uI";
      action = {
        __raw = ''
          function()
            vim.treesitter.inspect_tree()
            vim.api.nvim_input("I")
          end
        '';
      };
      options.desc = "Inspect Tree";
    }
    {
      mode = "n";
      key = "<leader>uZ";
      action = {
        __raw = ''
          function() Snacks.toggle.zoom():toggle() end
        '';
      };
      options.desc = "Toggle Zoom";
    }
    {
      mode = "n";
      key = "<leader>uz";
      action = {
        __raw = ''
          function() Snacks.toggle.zen():toggle() end
        '';
      };
      options.desc = "Toggle Zen Mode";
    }
    {
      mode = "n";
      key = "<leader>wm";
      action = {
        __raw = ''
          function() Snacks.toggle.zoom():toggle() end
        '';
      };
      options.desc = "Toggle Zoom";
    }
    {
      mode = "n";
      key = "<leader>qq";
      action = "<cmd>qa<cr>";
      options.desc = "Quit All";
    }
    # --- LazyVim git picker keys (editor.lua parity) ---
    {
      mode = "n";
      key = "<leader>gL";
      action = {
        __raw = ''
          function() require("snacks").picker.git_log({ cwd = vim.fn.getcwd() }) end
        '';
      };
      options.desc = "Git Log (cwd)";
    }
    {
      mode = "n";
      key = "<leader>gl";
      action = {
        __raw = ''
          function()
            local ok, root = pcall(Snacks.git.get_root)
            require("snacks").picker.git_log({ cwd = ok and root or vim.fn.getcwd() })
          end
        '';
      };
      options.desc = "Git Log";
    }
    {
      mode = "n";
      key = "<leader>gf";
      action = {
        __raw = ''
          function() require("snacks").picker.git_log_file() end
        '';
      };
      options.desc = "Git Current File History";
    }
    {
      mode = "n";
      key = "<leader>gb";
      action = {
        __raw = ''
          function() require("snacks").picker.git_log_line() end
        '';
      };
      options.desc = "Git Blame Line";
    }
    {
      mode = [
        "n"
        "x"
      ];
      key = "<leader>gB";
      action = {
        __raw = ''
          function() require("snacks").gitbrowse() end
        '';
      };
      options.desc = "Git Browse (open)";
    }
    {
      mode = [
        "n"
        "x"
      ];
      key = "<leader>gY";
      action = {
        __raw = ''
          function()
            require("snacks").gitbrowse({
              open = function(url) vim.fn.setreg("+", url) end,
              notify = false,
            })
          end
        '';
      };
      options.desc = "Git Browse (copy)";
    }
    # --- lazygit via snacks (LazyVim keymaps.lua parity; sets NVIM env so
    #     open-file inside lazygit uses the parent instance) ---
    {
      mode = "n";
      key = "<leader>gg";
      action = {
        __raw = ''
          function()
            local ok, root = pcall(Snacks.git.get_root)
            require("snacks").lazygit({ cwd = ok and root or vim.fn.getcwd() })
          end
        '';
      };
      options.desc = "Lazygit (Root Dir)";
    }
    {
      mode = "n";
      key = "<leader>gG";
      action = {
        __raw = ''
          function() require("snacks").lazygit() end
        '';
      };
      options.desc = "Lazygit (cwd)";
    }
    {
      mode = "n";
      key = "<leader>E";
      action = {
        __raw = ''
          function() require("snacks").explorer({ cwd = true }) end
        '';
      };
      options.desc = "Explorer Snacks (cwd)";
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
    {
      key = "<c-w><space>";
      action = {
        __raw = ''
          function() require("which-key").show({ keys = "<c-w>", loop = true }) end
        '';
      };
      options.desc = "Window Hydra Mode (which-key)";
    }
    {
      mode = "n";
      key = "`";
      action = "<C-w>w";
      options.desc = "Switch to Other Buffer";
    }
  ];
}
