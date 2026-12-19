# sops-nix secrets: module import plus the base secret definitions.
{ inputs, ... }:

{
  den.aspects.sops = {
    nixos = { pkgs, ... }: {
      imports = [ inputs.sops-nix.nixosModules.sops ];

      sops = {
        defaultSopsFile = ../../../secrets.yaml;
        # age.keyFile = "/home/drew/.config/sops/age/keys.txt";
        age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
        
        # Define the base secrets used by the hosts
        secrets.tailscale_key = { };
      };

      # Yubikey support
      services.pcscd.enable = true;

      environment.systemPackages = with pkgs; [
        age-plugin-yubikey
        sops
        age
      ];
    };

    homeManager = {
      xdg.configFile."sops/age/keys.txt".source = ./keys.txt;
    };
  };
}
