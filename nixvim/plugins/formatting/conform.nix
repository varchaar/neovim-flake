{
  pkgs,
  ...
}: {
  plugins.conform-nvim = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings = {
        cmd = [ "ConformInfo" ];
        event = "BufReadPre";
      };
    };

    settings = {
      formatters_by_ft = {
        lua = [ "stylua" ];
        nix = [ "nixfmt" ];
        # conform v9 dropped the nested {prettierd, prettier} fallback syntax;
        # prettierd ships in extraPackages so a single entry suffices
        javascript = [ "prettierd" ];
        javascriptreact = [ "prettierd" ];
        typescriptreact = [ "prettierd" ];
        typescript = [ "prettierd" ];
        vue = [ "prettierd" ];
        rust = [ "rustfmt" ];
        json = [ "jq" ];
        markdown = [ "markdownlint" ];
      };

      format_on_save =
        { __raw = ''
          function(bufnr)
            if vim.g.autoformat or vim.b[bufnr].autoformat then
              return { timeout_ms = 500, lsp_fallback = true }
            end
            return
          end
        ''; };
    };
  };

  extraPackages = with pkgs; [
    stylua
    alejandra
    prettierd
    rustfmt
    jq
    markdownlint-cli
    nixfmt
  ];

  # lazyvim parity: autoformat on by default
  extraConfigLua =
    ''
      vim.g.autoformat = true

      vim.api.nvim_create_user_command("FormatOnSaveToggle", function(args)
        if args.bang then
          vim.b.autoformat = not vim.b.autoformat
        else
          vim.g.autoformat = not vim.g.autoformat
        end
      end, {
        desc = "Toggle autoformat-on-save",
        bang = true,
      })
    '';

  keymaps = [
    {
      mode = "n";
      key = "<leader>cf";
      action =
        { __raw = ''
          function ()
            require("conform").format()
          end
        ''; };
      options = {
        desc = "Format";
      };
    }
    {
      mode = "n";
      key = "<leader>uF";
      action = "<cmd>FormatOnSaveToggle<cr>";
      options = {
        desc = "Toggle autoformat-on-save";
      };
    }
  ];
}
