# MCXboxBroadcast standalone container.
{ den, ... }:

{
  den.aspects.mcxbox-broadcast = {
    includes = [
      den.aspects.podman
    ];

    nixos = { ... }: {
      virtualisation.oci-containers.containers."mcxb-mcxboxbroadcast" = {
        image = "ghcr.io/mcxboxbroadcast/standalone:master";
        volumes = [
          "/var/lib/MCXboxBroadcast:/opt/app/config:rw,U"
        ];
        log-driver = "journald";
        extraOptions = [
          "--network=host"
        ];
        labels = {
          "io.containers.autoupdate" = "registry";
        };
      };
    };
  };
}
