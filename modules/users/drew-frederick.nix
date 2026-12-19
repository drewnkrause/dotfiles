# Drew's desktop additions on frederick only.
#
# The aspects below carry both nixos and homeManager parts; including them
# here places both parts for drew@frederick. Their nixos parts reach the
# frederick host because frederick includes den.batteries.user-aspects
# (see hosts/frederick/configuration.nix).
{ den, ... }:

{
  den.aspects."drew@frederick" = {
    includes = [
      den.aspects.desktop
      den.aspects.foot
      den.aspects.niri
      den.aspects.noctalia
    ];
  };
}