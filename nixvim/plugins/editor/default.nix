{
  imports = [
    ./telescope.nix
    ./gitsigns.nix
    ./marks.nix
    ./flash.nix
    ./yanky.nix
    ./todo-comments.nix
    ./grug-far.nix
  ];

  plugins = {
    illuminate = {
      enable = true;
      settings = {
        delay = 200;
        large_file_cutoff = 2000;
        filetypes_denylist = [
          "dirvish"
          "fugitive"
          "alpha"
        ];
      };
    };
  };
}
