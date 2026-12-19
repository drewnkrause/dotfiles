# sops-nix secrets: module import plus the base secret definitions.
{ inputs, ... }:

{
  den.aspects.sops = {
    nixos = { ... }: {
      imports = [ inputs.sops-nix.nixosModules.sops ];

      sops = {
        defaultSopsFile = ../../../secrets.yaml;
        age.keyFile = "/home/drew/.config/sops/age/keys.txt";

        # Define the base secrets used by the hosts
        secrets.tailscale_key = { };
      };
    };
  };
}