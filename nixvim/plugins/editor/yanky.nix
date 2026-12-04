{
  plugins.sqlite-lua.enable = true;

  plugins.yanky = {
    enable = true;
    settings = {
      ring = {
        history_length = 100;
        storage = "sqlite";
      };
    };
  };
}
