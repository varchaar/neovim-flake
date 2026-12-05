{
  description = "A nixvim configuration";

  inputs = {
    nixvim.url = "github:nix-community/nixvim";
    flake-utils.url = "github:numtide/flake-utils";

    #vim plugins
    plugin_pokemon-nvim = {
      url = "github:ColaMint/pokemon.nvim";
      flake = false;
    };
    plugin_chameleon-nvim = {
      url = "github:varchaar/chameleon.nvim";
      flake = false;
    };
  };

  outputs =
    {
      nixvim,
      flake-utils,
      ...
    } @ inputs:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixvim.inputs.nixpkgs {
          inherit system;
          overlays = [
            (final: prev: {
              neovimPlugins = (prev.neovimPlugins or { }) // {
                pokemon-nvim = prev.vimUtils.buildVimPlugin {
                  pname = "pokemon-nvim";
                  version = "master";
                  src = inputs.plugin_pokemon-nvim;
                };
                chameleon-nvim = prev.vimUtils.buildVimPlugin {
                  pname = "chameleon-nvim";
                  version = "master";
                  src = inputs.plugin_chameleon-nvim;
                };
              };
            })
          ];
        };
        nixvimLib = nixvim.lib.${system};
        nixvim' = nixvim.legacyPackages.${system};
        nvim = nixvim'.makeNixvimWithModule {
          inherit pkgs;
          module = import ./nixvim;
        };
      in
      {
        checks = {
          # Run `nix flake check .` to verify that your config is not broken
          default = nixvimLib.check.mkTestDerivationFromNvim {
            inherit nvim;
            name = "A nixvim configuration";
          };
        };

        packages = {
          # Lets you run `nix run .` to start nixvim
          default = nvim;
        };
      }
    );
}
