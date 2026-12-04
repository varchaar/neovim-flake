{
  imports = [
    ./telescope.nix
    ./gitsigns.nix
    ./marks.nix
    ./flash.nix
    ./yanky.nix
    ./todo-comments.nix
  ];

  plugins = {
    illuminate = {
      enable = true;
      delay = 200;
      largeFileCutoff = 2000;
      filetypesDenylist = [
        "dirvish"
        "fugitive"
        "alpha"
      ];
    };
  };
}
