# Starship prompt with fleet-wide config.
{ ... }:

{
  den.aspects.starship = {
    homeManager = {
      programs.starship = {
        enable = true;
        enableZshIntegration = true;
        enableBashIntegration = true;
      };

      xdg.configFile."starship.toml".source = ./starship.toml;
    };
  };
}