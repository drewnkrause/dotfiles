# Base system configuration shared by every host.
{ inputs, ... }:

{
  den.aspects.base = {
    nixos = { pkgs, ... }: {
      # Time zone and locale
      time.timeZone = "America/Chicago";
      i18n.defaultLocale = "en_US.UTF-8";

      # Shell configuration
      programs.zsh.enable = true;

      # Nix configuration
      nix.settings.experimental-features = [ "nix-command" "flakes" ];
      nix.settings.trusted-users = [ "drew" ];

      # Allow unfree packages by default
      nixpkgs.config.allowUnfree = true;

      # Common packages
      environment.systemPackages = [
        pkgs.p7zip
      ];

      # Home Manager integration (den imports the HM module itself for every
      # user carrying the homeManager class).
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = { inherit inputs; };
      };

      # Base user definition for Drew (merged with host-specific config)
      users.users.drew = {
        isNormalUser = true;
        description = "Drew Krause";
        shell = pkgs.zsh;
        openssh.authorizedKeys.keys = [
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIEE7vqBTpuAiKT5YBr3UigtIHr3ICkccmdL+fVLl94vuAAAABHNzaDo= primary-yubikey"
          "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIDsd8WcigFSY7bXChRp1AU0oWp0Vz02ZJYudhKsXddFpAAAABHNzaDo= secondary-yubikey"
        ];
      };
    };
  };
}