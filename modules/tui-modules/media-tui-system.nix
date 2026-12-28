{...}: {
  flake.nixosModules."media-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # TERMINAL / CLI COMMUNICATION & MEDIA
      # ================================================================

      aerc # Terminal email client
      cmus # Terminal music player
      gomuks-desktop # Matrix terminal client
      irssi # Terminal IRC client
      musikcube # Terminal music player
      ncmpcpp # MPD terminal client
      neomutt # Terminal email client
      newsboat # Terminal RSS reader
      rmpc # MPD terminal client
      weechat # Terminal IRC client
    ];
  };
}
