# Foot terminal emulator.
{ ... }:

{
  den.aspects.foot = {
    homeManager = {
      programs.foot = {
        enable = true;
        settings.main.font = "Jetbrains Mono:size=12";
      };
    };
  };
}