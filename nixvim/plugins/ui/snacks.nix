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
}
