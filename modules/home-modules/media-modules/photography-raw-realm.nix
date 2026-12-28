{...}: {
  flake.homeModules = {
    "photography-raw-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        darktable
        rawtherapee
        digikam
        entangle
        rapid-photo-downloader
      ];
    };
  };
}
