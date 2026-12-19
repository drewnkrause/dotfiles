# Drew's base user environment (every host): shell, git, editors, prompt.
# Host-specific additions live in "drew@<host>" aspects, e.g. drew-frederick.nix.
{ den, ... }:

{
  den.aspects.drew = {
    includes = [
      den.aspects.zsh
      den.aspects.git
      den.aspects.editor
      den.aspects.starship
      den.aspects.sops
    ];

    homeManager = { config, pkgs, ... }: {
      # Home Manager details
      home.username = "drew";
      home.homeDirectory = "/home/drew";
      home.stateVersion = "25.11";

      home.packages = with pkgs; [
        fastfetch
        nixfmt
        antigravity-cli
      ];

      home.sessionVariables = {
        EDITOR = "hx";
        NPM_CONFIG_PREFIX = "${config.home.homeDirectory}/.npm-global";
      };

      home.sessionPath = [
        "${config.home.homeDirectory}/.npm-global/bin"
      ];

      # Let Home Manager install and manage itself
      programs.home-manager.enable = true;
    };
  };
}
