# Navidrome music server with the nd-lyrics plugin baked in.
{ den, ... }:

{
  den.aspects.navidrome = {
    includes = [
      den.aspects.sops
    ];

    nixos = { config, pkgs, ... }:
      {
        sops.secrets.navidrome_env = { };

        users.users.navidrome.extraGroups = [ "media" ];

        environment.systemPackages = [ pkgs.ffmpeg-full ];

        services.navidrome = {
          enable = true;
          environmentFile = config.sops.secrets.navidrome_env.path;

          # plugins = [
          #   pkgs.navidromePlugins.lyrics-plugin
          # ];

          withPlugins = p: [ p.lyrics-plugin ];
          
          settings = {
            Address = "0.0.0.0";
            Port = 4533;
            MusicFolder = "/mnt/media/music";

            LyricsPriority = "nd-lyrics,.lrc,.txt,embedded";

            ScanInterval = "1m";
            SessionTimeout = "24h";
          };
        };
      };
  };
}
