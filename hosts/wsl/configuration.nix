# Host aspect for wsl — the dev box.
# The NixOS-WSL module itself is wired up by den.hosts...wsl.wsl.enable in
# modules/den.nix (den's wsl battery imports the nixos-wsl input's module).
{ den, ... }:

{
  den.aspects.wsl = {
    includes = [
      # Base system
      den.aspects.base
      den.aspects.podman
    ];

    nixos = { pkgs, ... }: {
      # WSL-specific configurations
      wsl = {
        defaultUser = "drew";
        ssh-agent.enable = true;
      };

      networking.hostName = "wsl";

      # User configuration matching your other hosts (extended from base)
      users.users.drew = {
        extraGroups = [ "wheel" "docker" ];
      };

      # Development-focused CLI tools from your scoop list
      environment.systemPackages = with pkgs; [
        # Development & Version Control
        git
        nodejs_22
        corepack
        jdk17
        jdt-language-server # Matches jdtls
        ripgrep
        fzf
        wget
        openssl
        go
        gopls
        uv

        # Text Processing & Utilities
        helix
        neovim
        pandoc
        typst
        ffmpeg

        # Prompt & Shell
        starship
        zoxide
      ];

      # Re-using your existing shell and secret configurations
      programs.nix-ld.enable = true;

      system.stateVersion = "25.11";
    };
  };
}