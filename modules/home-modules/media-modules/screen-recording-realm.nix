{...}: {
  flake.homeModules = {
    "screen-recording-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        obs-studio
        gpu-screen-recorder
        # wf-recorder
      ];
    };
  };
}
