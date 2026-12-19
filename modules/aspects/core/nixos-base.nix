# Base NixOS settings for bare-metal hosts (boot, networking, input).
# WSL does not include this aspect.
{ ... }:

{
  den.aspects.nixos-base = {
    nixos = { pkgs, ... }: {
      # Bootloader
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      # Networking
      networking.networkmanager.enable = true;
      networking.firewall.enable = true;

      # X11 keymap
      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };

      # Extra locales
      i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
      };

      # Passwordless sudo for wheel group
      security.sudo.wheelNeedsPassword = false;

      # pcscd for use with age
      services.pcscd.enable = true;

      environment.systemPackages = [
        pkgs.age-plugin-yubikey
      ];
    };
  };
}
