{...}: {
  globals.mapleader = " ";
  keymaps = [
    # --- LazyVim core keymaps (config/lua/config/keymaps.lua parity) ---
    {
      mode = [
        "n"
        "x"
      ];
      key = "j";
      action = {
        __raw = ''
          function()
            if vim.v.count > 0 then
              return "j"
            end
            return "gj"
          end
        '';
      };
      options = {
        desc = "Down";
        expr = true;
        silent = true;
      };
    }
    {
      mode = [
        "n"
        "x"
      ];
      key = "k";
      action = {
        __raw = ''
          function()
            if vim.v.count > 0 then
              return "k"
            end
            return "gk"
          end
        '';
      };
      options = {
        desc = "Up";
        expr = true;
        silent = true;
      };
    }
    {
      mode = "n";
      key = "<C-Up>";
      action = "<cmd>resize +2<cr>";
      options.desc = "Increase Window Height";
    }
    {
      mode = "n";
      key = "<C-Down>";
      action = "<cmd>resize -2<cr>";
      options.desc = "Decrease Window Height";
    }
    {
      mode = "n";
      key = "<C-Left>";
      action = "<cmd>vertical resize -2<cr>";
      options.desc = "Decrease Window Width";
    }
    {
      mode = "n";
      key = "<C-Right>";
      action = "<cmd>vertical resize +2<cr>";
      options.desc = "Increase Window Width";
    }
    {
      mode = "n";
      key = "<A-j>";
      action = {
        __raw = ''
          function()
            return "<cmd>execute 'move .+' . v:count1<cr>=="
          end
        '';
      };
      options = {
        desc = "Move Down";
        expr = true;
      };
    }
    {
      mode = "n";
      key = "<A-k>";
      action = {
        __raw = ''
          function()
            return "<cmd>execute 'move .-' . (v:count1 + 1)<cr>=="
          end
        '';
      };
      options = {
        desc = "Move Up";
        expr = true;
      };
    }
    {
      mode = "n";
      key = "n";
      action = {
        __raw = ''
          function()
            return ("Nn")[vim.v.searchforward] .. "zv"
          end
        '';
      };
      options = {
        desc = "Next Search Result";
        expr = true;
      };
    }
    {
      mode = "n";
      key = "N";
      action = {
        __raw = ''
          function()
            return ("nN")[vim.v.searchforward] .. "zv"
          end
        '';
      };
      options = {
        desc = "Prev Search Result";
        expr = true;
      };
    }
    {
      mode = [
        "i"
        "x"
        "n"
        "s"
      ];
      key = "<C-s>";
      action = "<cmd>w<cr><esc>";
      options.desc = "Save File";
    }
    {
      mode = "n";
      key = "<leader>K";
      action = "<cmd>norm! K<cr>";
      options.desc = "Keywordprg";
    }
    {
      mode = "x";
      key = "<";
      action = "<gv";
      options = {desc = "Less Indent";};
    }
    {
      mode = "x";
      key = ">";
      action = ">gv";
      options = {desc = "More Indent";};
    }
    {
      mode = "n";
      key = "gco";
      action = "o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>";
      options.desc = "Add Comment Below";
    }
    {
      mode = "n";
      key = "gcO";
      action = "O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>";
      options.desc = "Add Comment Above";
    }
    {
      mode = "n";
      key = "<leader>fn";
      action = "<cmd>enew<cr>";
      options.desc = "New File";
    }
    {
      mode = "n";
      key = "<leader>ur";
      action = "<Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-L><CR>";
      options.desc = "Redraw / Clear hlsearch / Diff Update";
    }
    {
      mode = "n";
      key = "<leader>cd";
      action = "<cmd>lua vim.diagnostic.open_float()<cr>";
      options.desc = "Line Diagnostics";
    }
    {
      mode = "n";
      key = "]d";
      action = {
        __raw = ''
          function()
            vim.diagnostic.jump({ count = vim.v.count1, float = true })
          end
        '';
      };
      options = {
        desc = "Next Diagnostic";
        expr = true;
      };
    }
    {
      mode = "n";
      key = "[d";
      action = {
        __raw = ''
          function()
            vim.diagnostic.jump({ count = -vim.v.count1, float = true })
          end
        '';
      };
      options = {
        desc = "Prev Diagnostic";
        expr = true;
      };
    }
    {
      mode = "n";
      key = "[q";
      action = {
        __raw = "vim.cmd.cprev";
      };
      options.desc = "Previous Quickfix";
    }
    {
      mode = "n";
      key = "]q";
      action = {
        __raw = "vim.cmd.cnext";
      };
      options.desc = "Next Quickfix";
    }
    {
      mode = "n";
      key = "<leader>bi";
      action = {
        __raw = ''
          function() require("snacks").bufdelete.invisible() end
        '';
      };
      options.desc = "Delete Invisible Buffers";
    }
    {
      mode = "n";
      key = "<leader>bb";
      action = "<cmd>e #<cr>";
      options.desc = "Switch to Other Buffer";
    }
    # --- existing window/buffer navigation ---
    {
      mode = "n";
      key = "<leader>e";
      action = {
        __raw = ''
          function() require("snacks").explorer() end
        '';
      };
      options = {
        desc = "Toggle Explorer";
      };
    }

    {
      mode = "n";
      key = "<C-h>";
      action = "<C-w>h";
      options = {
        desc = "Go to Left Window";
      };
    }
    {
      mode = "n";
      key = "<C-j>";
      action = "<C-w>j";
      options = {
        desc = "Go to Lower Window";
        remap = true;
      };
    }
    {
      mode = "n";
      key = "<C-k>";
      action = "<C-w>k";
      options = {
        desc = "Go to Upper Window";
        remap = true;
      };
    }
    {
      mode = "n";
      key = "<C-l>";
      action = "<C-w>l";
      options = {
        desc = "Go to Right Window";
        remap = true;
      };
    }
    # Window management
    {
      mode = "n";
      key = "<leader>ww";
      action = "<C-W>p";
      options = {
        desc = "Other Window";
        remap = true;
      };
    }
    {
      mode = "n";
      key = "<leader>wd";
      action = "<C-W>c";
      options = {
        desc = "Delete Window";
        remap = true;
      };
    }
    {
      mode = "n";
      key = "<leader>w-";
      action = "<C-W>s";
      options = {
        desc = "Split Window Below";
        remap = true;
      };
    }
    {
      mode = "n";
      key = "<leader>w|";
      action = "<C-W>v";
      options = {
        desc = "Split Window Right";
        remap = true;
      };
    }
    {
      mode = "n";
      key = "<leader>-";
      action = "<C-W>s";
      options = {
        desc = "Split Window Below";
        remap = true;
      };
    }
    {
      mode = "n";
      key = "<leader>|";
      action = "<C-W>v";
      options = {
        desc = "Split Window Right";
        remap = true;
      };
    }
    {
      mode = ["n" "v"];
      key = "<leader>ca";
      action =
        { __raw = ''vim.lsp.buf.code_action''; };
      options = {
        desc = "Code Action";
        remap = true;
      };
    }
  ];
}
