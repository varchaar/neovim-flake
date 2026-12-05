{
  plugins.nix-develop = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings.event = "User DeferredUIEnter";
    };
  };
}
