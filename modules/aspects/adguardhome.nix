# AdGuard Home DNS sinkhole (reached via Caddy, not opened directly).
{ ... }:

{
  den.aspects.adguardhome = {
    nixos = { ... }: {
      services.adguardhome = {
        enable = true;
        openFirewall = false;
      };
    };
  };
}