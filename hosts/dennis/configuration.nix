# Host aspect for dennis — the server host.
# Feature aspects below bring their own nixos configuration; host-specific
# settings live in the nixos block.
{ den, ... }:

{
  den.aspects.dennis = {
    includes = [
      # Base system
      den.aspects.base
      den.aspects.nixos-base
      den.aspects.ssh
      den.aspects.tailscale
      den.aspects.sops

      # Network services
      den.aspects.caddy
      den.aspects.adguardhome
      den.aspects.vaultwarden
      den.aspects.navidrome
      den.aspects.samba

      # Containers
      den.aspects.podman
      den.aspects.home-assistant
      # den.aspects.minecraft-bedrock
      den.aspects.tmodloader
      # den.aspects.mcxbox-broadcast
      den.aspects.asknavidrome
      den.aspects.music-assistant
      # den.aspects.factorio  # kept in modules/aspects/services/, enable when needed
    ];

    nixos = { config, pkgs, ... }: {
      imports = [
        # Hardware scan results
        ./hardware-configuration.nix

        # NWT fire danger watcher (ntfy notifications)
        ./fire-watcher.nix
      ];

      # Host identification
      networking.hostName = "dennis";

      # Storage mounts
      fileSystems."/mnt" = {
        device = "/dev/disk/by-uuid/9d4382c6-8d82-4628-aa29-e9c1b21d0f0a";
        fsType = "ext4";
        options = [ "defaults" "nofail" ];
      };

      # Host-specific user details
      users.groups.media = { };
      users.users.drew = {
        extraGroups = [ "networkmanager" "wheel" "docker" "media" ];
      };

      # Host-specific system packages
      environment.systemPackages = with pkgs; [
        sops
        age
        (pkgs.python313.withPackages (ps: with ps; [
          requests
        ]))
      ];

      # Host-specific service enablement/configuration
      services.fire-danger-watcher = {
        enable = true;
        ntfyTopic = "cass_fire_danger";
        county = "Cass";
      };

      services.terraria = {
        enable = true;
        port = 7777;
        openFirewall = true;
        worldPath = "${config.services.terraria.dataDir}/world.wld";
      };

      # Host-specific firewall settings
      networking.firewall.trustedInterfaces = [ "tailscale0" ];

      # System state version
      system.stateVersion = "25.11";
    };
  };
}
