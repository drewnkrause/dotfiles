# Editors: Helix (primary, EDITOR=hx), Neovim, nixd for Nix LSP.
{ ... }:

{
  den.aspects.editor = {
    homeManager = { pkgs, ... }: {
      home.packages = [
        pkgs.nixd
      ];

      programs.helix = {
        enable = true;
        settings = {
          theme = "gruvbox";
          editor = {
            true-color = true;
            cursor-shape = {
              normal = "block";
              insert = "bar";
              select = "underline";
            };
            indent-guides.render = true;
            indent-guides.character = "▏";
          };
        };
      };

      programs.neovim = {
        enable = true;
        withPython3 = false;
        withRuby = false;
      };
    };
  };
}