{
  pkgs,
  config,
  ...
}: {
  plugins.alpha = {
    enable = true;
    theme = "dashboard";
  };

  extraPlugins = [
    pkgs.neovimPlugins.pokemon-nvim
  ];

  extraConfigLua = ''
    local dashboard = require("alpha.themes.dashboard")
    local pokemon = require('pokemon')

    math.randomseed(os.time())
    local pokemonNumber = string.format("%04d", math.random(1, 493))
    pokemon.setup({
      number = pokemonNumber,
      size = 'auto',
    })
    dashboard.section.header.val = pokemon.header()

    dashboard.section.buttons.val = {
      dashboard.button("f", " " .. "Find File", ":Telescope find_files <CR>"),
      dashboard.button("n", " " .. "New File", ":ene <BAR> startinsert <CR>"),
      dashboard.button("g", " " .. "Find Text", ":Telescope live_grep <CR>"),
      dashboard.button("r", " " .. "Recent Files", ":Telescope oldfiles <CR>"),
      dashboard.button("c", " " .. "Config", ":e ~/.dotfiles <CR>"),
      dashboard.button("s", " " .. "Restore Session", [[:lua require("persistence").load() <cr>]]),
      dashboard.button("p", "󰐝 " .. "Pokédex", ":PokemonTogglePokedex <CR>"),
      dashboard.button("q", " " .. "Quit", ":qa<CR>"),
    }
    for _, button in ipairs(dashboard.section.buttons.val) do
      button.opts.hl = "AlphaButtons"
      button.opts.hl_shortcut = "AlphaShortcut"
    end
    dashboard.section.header.opts.hl = "AlphaHeader"
    dashboard.section.buttons.opts.hl = "AlphaButtons"
    dashboard.section.footer.opts.hl = "AlphaFooter"
    require("alpha").setup(dashboard.opts)
  '';
}
