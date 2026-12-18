# Den fleet definition: which hosts exist, which users they have, and the
# global schema choices. Feature configuration lives in modules/aspects/,
# one file per feature; host-specific wiring lives in hosts/*/configuration.nix.
{ ... }:

{
  # --- Hosts ---
  # Den builds each host (plus its Home Manager environment) from here.
  # flake.nix exposes cfg.flake.nixosConfigurations.<host>.
  den.hosts.x86_64-linux.dennis.users.drew = { };
  den.hosts.x86_64-linux.frederick.users.drew = { };
  den.hosts.x86_64-linux.wsl.users.drew = { };

  # The wsl host gets the NixOS-WSL module from the nixos-wsl flake input
  # automatically (den's wsl battery defaults wsl.module to it).
  den.hosts.x86_64-linux.wsl.wsl.enable = true;

  # Every user gets a Home Manager environment in addition to the lightweight
  # "user" class.
  den.schema.user.classes = [ "user" "homeManager" ];

  # Adopt den's #694 end state: user-placed nixos content only reaches a host
  # when the host explicitly accepts it (frederick includes the user-aspects
  # battery for the desktop aspects that drew@frederick places). This turns
  # off the transition defaults, so no migration warnings.
  den.migrations.user-host-content.acknowledged = true;
}