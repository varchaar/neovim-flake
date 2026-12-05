{
  plugins.neorg = {
    enable = true;
    settings = {
      load = {
        "core.defaults".__empty = null;
        "core.concealer".__empty = null;
        "core.tangle".__empty = null;
        "core.export".__empty = null;
        "core.export.markdown".__empty = null;
        "core.dirman".config.workspaces = {
          notes = "~/notes";
        };
      };
    };
  };
}
