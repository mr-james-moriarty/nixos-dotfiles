{...}:
{
  flake.homeModules.noctalia = {
        programs.noctalia = {
      enable = true;
      };
        xdg.configFile."noctalia".source = ./noctalia-config.toml;

  };
}