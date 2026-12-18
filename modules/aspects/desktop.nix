# Desktop user environment: Zen Browser, theming, and desktop apps.
# Placed on a user (drew@frederick), not on the host.
{ inputs, ... }:

{
  den.aspects.desktop = {
    homeManager = { config, pkgs, ... }: {
      imports = [ inputs.zen-browser.homeModules.beta ];

      home.packages = with pkgs; [
        # firefox
        nemo
        peazip
        vscode
        spotify
      ];

      programs.zen-browser = {
        enable = true;
        setAsDefaultBrowser = true;
      };

      gtk = {
        enable = true;
        iconTheme = {
          name = "Papirus-Dark"; # or "Adwaita"
          package = pkgs.papirus-icon-theme; # or pkgs.adwaita-icon-theme
        };
        theme = {
          name = "Adwaita-dark";
          package = pkgs.gnome-themes-extra;
        };
        gtk4.theme = config.gtk.theme;
      };

      home.pointerCursor = {
        enable = true;
        gtk.enable = true;
        x11.enable = true;
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
        size = 16; # Logical size
      };
    };
  };
}