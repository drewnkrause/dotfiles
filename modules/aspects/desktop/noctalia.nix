# Noctalia: the greeter on the system side, the shell/companion on the user
# side, plus the services Noctalia recommends — one feature, one place.
{ inputs, ... }:

{
  den.aspects.noctalia = {
    nixos = { pkgs, ... }: {
      imports = [ inputs.noctalia-greeter.nixosModules.default ];

      services.displayManager.noctalia-greeter = {
        enable = true;

        # Optional configuration
        greeter-args = "";
        # Full declarative greeter.toml (overwritten on each activation).
        settings = {
          cursor = {
            theme = "Bibata-Modern-Classic";
            size = 16;
            path = "${pkgs.bibata-cursors}/share/icons";
          };
          keyboard = {
            layout = "us";
          };
        };
      };

      # Noctalia recommended services
      hardware.bluetooth.enable = true;
      services.tuned.enable = true;
      services.upower.enable = true;
    };

    homeManager = {
      imports = [ inputs.noctalia.homeModules.default ];

      programs.noctalia = {
        enable = true;
        settings = ./noctalia.toml;
      };
    };
  };
}