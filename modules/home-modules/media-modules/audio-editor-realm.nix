{...}: {
  flake.homeModules = {
    "audio-editor-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        audacity
      ];
    };
  };
}
