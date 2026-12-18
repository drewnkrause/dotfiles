# Niri: system enablement (with scratchpad support) on one side, Drew's
# window-manager configuration on the other — one feature, one place.
{ inputs, ... }:

{
  den.aspects.niri = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        inputs.niri-scratchpad.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

      programs.niri = {
        enable = true;
      };
    };

    # Drew's niri settings live in their own file (kept whole for readability).
    # The _ prefix keeps import-tree from loading it at the flake root.
    homeManager.imports = [ ./_niri-config.nix ];
  };
}