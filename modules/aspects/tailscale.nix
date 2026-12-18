# Tailscale mesh VPN.
{ ... }:

{
  den.aspects.tailscale = {
    nixos = { ... }: {
      services.tailscale = {
        enable = true;
      };
    };
  };
}