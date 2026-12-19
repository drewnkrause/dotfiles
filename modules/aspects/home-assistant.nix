# Home Assistant stack: HA, Mosquitto MQTT broker, Govee-to-MQTT bridge.
{ den, ... }:

{
  den.aspects.home-assistant = {
    includes = [
      den.aspects.sops
      den.aspects.podman
    ];

    nixos = { config, ... }: {
      sops.secrets.govee_env = { };

      virtualisation.oci-containers.containers = {
        "govee2mqtt" = {
          image = "ghcr.io/wez/govee2mqtt:latest";
          environment = {
            "GOVEE_EMAIL" = "drewkrause2@gmail.com";
            "GOVEE_MQTT_HOST" = "localhost";
            "GOVEE_MQTT_PORT" = "1883";
            "GOVEE_TEMPERATURE_SCALE" = "F";
            "RUST_LOG_STYLE" = "always";
            "TZ" = "America/Chicago";
          };
          environmentFiles = [ config.sops.secrets.govee_env.path ];
          log-driver = "journald";
          extraOptions = [
            "--network=host"
          ];
          labels = {
            "io.containers.autoupdate" = "registry";
          };
        };

        "home-assistant-eclipse-mosquitto" = {
          image = "docker.io/library/eclipse-mosquitto:latest";
          ports = [
            "1883:1883/tcp"
          ];
          log-driver = "journald";
          labels = {
            "io.containers.autoupdate" = "registry";
          };
        };

        "homeassistant" = {
          image = "ghcr.io/home-assistant/home-assistant:stable";
          volumes = [
            "/etc/localtime:/etc/localtime:ro"
            "/var/lib/HomeAssistant:/config:rw"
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
  };
}