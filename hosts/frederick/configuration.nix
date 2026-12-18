# Host aspect for frederick — the desktop host.
#
# Desktop features (niri, noctalia, foot, zen-browser, theming) are placed
# on the user instead: see modules/aspects/drew-frederick.nix. Including
# den.batteries.user-aspects here lets the host accept the nixos parts of
# those user-placed aspects.
{ den, ... }:

{
  den.aspects.frederick = {
    includes = [
      # Base system
      den.aspects.base
      den.aspects.nixos-base
      den.aspects.ssh
      den.aspects.tailscale
      den.aspects.sops

      # Accept nixos content from drew's user aspects (desktop, niri,
      # noctalia, ...)
      den.batteries.user-aspects
    ];

    nixos = { pkgs, ... }: {
      imports = [
        # Hardware scan results
        ./hardware-configuration.nix
      ];

      # Host identification
      networking.hostName = "frederick";

      # Host-specific user details
      users.groups.media = { };
      users.users.drew = {
        extraGroups = [ "networkmanager" "wheel" "docker" "media" ];
      };

      # Graphics
      hardware.graphics = {
        enable = true;
      };

      services.pipewire.enable = true;

      environment.systemPackages = with pkgs; [
        mesa
        libglvnd
        # xdg-desktop-portal-gtk
      ];

      fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
      ];

      # Fingerprint reader (login disabled until the pam stack is sorted)
      services.fprintd.enable = true;
      security.pam.services.login.fprintAuth = false;

      # environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop/portal" ];
      system.stateVersion = "25.05";
    };
  };
}