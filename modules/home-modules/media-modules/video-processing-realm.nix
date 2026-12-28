{...}: {
  flake.homeModules = {
    "video-processing-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        # ffmpeg-full
        # handbrake
        mkvtoolnix
        ffmpegthumbnailer
        mediainfo
      ];
    };
  };
}
