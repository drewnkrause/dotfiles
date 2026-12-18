# Hardened SSH daemon.
{ ... }:

{
  den.aspects.ssh = {
    nixos = { ... }: {
      services.openssh = {
        enable = true;
        settings = {
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
          PermitRootLogin = "no";
          AllowUsers = [ "drew" ];
        };
      };
    };
  };
}