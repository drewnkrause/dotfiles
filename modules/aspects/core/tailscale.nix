# Tailscale mesh VPN.
{ ... }:

{
  den.aspects.tailscale = {
    nixos = { ... }: {
      services.tailscale = {
        enable = true;
      };

      boot.kernel.sysctl = {
        "net.ipv4.ip_forward" = 1;
        "net.ipv6.conf.all.forwarding" = 1;
      };
    };
  };
}