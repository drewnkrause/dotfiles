# Minecraft Bedrock server (mc-server-bds container).
{ den, ... }:

{
  den.aspects.minecraft-bedrock = {
    includes = [
      den.aspects.podman
    ];

    nixos = { ... }: {
      virtualisation.oci-containers.containers."mc-server-bds" = {
        image = "docker.io/itzg/minecraft-bedrock-server:latest";
        environment = {
          "DIFFICULTY" = "hard";
          "EULA" = "TRUE";
          "LEVEL_NAME" = "§l§4C§fC§4U";
          "MAX_PLAYERS" = "100";
          "PLAYER_IDLE_TIMEOUT" = "0";
          "SERVER_NAME" = "§l§4C§fC§4U";
        };
        volumes = [
          "/var/lib/mc-server/data:/data:rw"
        ];
        log-driver = "journald";
        extraOptions = [
          "--network=host"
        ];
        labels = {
          "io.containers.autoupdate" = "registry";
        };
      };
      networking.firewall = {
        allowedTCPPorts = [ 19132 19133 ];
        allowedUDPPorts = [ 19132 19133 ];
      };
    };
  };
}
