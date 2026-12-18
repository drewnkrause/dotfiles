# Vaultwarden password server (localhost only, fronted by Caddy).
{ ... }:

{
  den.aspects.vaultwarden = {
    nixos = { ... }: {
      services.vaultwarden = {
        enable = true;
        config = {
          ROCKET_ADDRESS = "127.0.0.1";
          ROCKET_PORT = 6574;
          SIGNUPS_ALLOWED = "false";
          DOMAIN = "https://vw.drewkrause.dev";
        };
      };
    };
  };
}