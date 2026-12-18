{
  description = "Drew K's dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    den.url = "github:denful/den";

    import-tree.url = "github:vic/import-tree";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
    };

    niri-scratchpad = {
      url = "github:argosnothing/niri-scratchpad";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
  };

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

  outputs = { nixpkgs, ... }@inputs:
    let
      # Den evaluates the whole fleet in one pass: flakeModule provides the
      # aspect system, the hosts/*/configuration.nix files declare each host
      # aspect, and modules/ holds the shared aspects. Hosts are built by den
      # itself (including their Home Manager environments) and exposed through
      # cfg.flake.nixosConfigurations.<host>.
      cfg = (nixpkgs.lib.evalModules {
        specialArgs = { inherit inputs; };
        modules = [
          inputs.den.flakeModule

          # Host aspects (one per machine)
          ./hosts/dennis/configuration.nix
          ./hosts/frederick/configuration.nix
          ./hosts/wsl/configuration.nix

          # Shared aspects
          (inputs.import-tree ./modules)
        ];
      }).config;
    in
    {
      nixosConfigurations = {
        dennis = cfg.flake.nixosConfigurations.dennis;
        frederick = cfg.flake.nixosConfigurations.frederick;
        wsl = cfg.flake.nixosConfigurations.wsl;
      };
    };
}