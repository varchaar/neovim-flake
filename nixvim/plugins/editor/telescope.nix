{
  plugins.telescope = {
    enable = true;
    # keymaps removed for lazyvim parity: fuzzy keys go through Snacks.picker
    extensions = {
      fzf-native = {
        enable = true;
        settings.fuzzy = true;
      };
    };
    settings = {
      defaults = {
        prompt_prefix = " ";
        selection_caret = " ";
        mappings = {
          n = {
            q = {
              __raw = ''
                function(...)
                  return require("telescope.actions").close(...)
                end'';
            };
          };
        };
      };
    };
  };
}
