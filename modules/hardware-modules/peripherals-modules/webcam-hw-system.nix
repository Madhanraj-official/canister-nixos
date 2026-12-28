{...}: {
  flake.nixosModules."webcam-hw-system" = {pkgs, ...}: {
    # ================================================================
    # WEBCAM / V4L2
    # ================================================================

    boot.kernelModules = [
      "uvcvideo"
      "videodev"
    ];

    environment.systemPackages = with pkgs; [
      v4l-utils
      guvcview
    ];
  };
}
