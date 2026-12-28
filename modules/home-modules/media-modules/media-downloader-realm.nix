{...}: {
  flake.homeModules = {
    "media-downloader-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        yt-dlp
      ];
    };
  };
}
