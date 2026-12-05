{
  plugins.todo-comments = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings = {
        cmd = [
          "TodoTrouble"
          "TodoTelescope"
        ];
        event = "BufReadPre";
      };
    };
    settings = {
      keywords = {
        FIX = {
          icon = " ";
          color = "error";
          priority = 100;
        };
        TODO = {
          icon = " ";
          color = "info";
        };
        FIXME = {
          icon = "";
          color = "warning";
          priority = 200;
        };
        HACK = {
          icon = " ";
          color = "warning";
        };
        WARN = {
          icon = " ";
          color = "warning";
          priority = 300;
        };
      };
    };
  };
}
