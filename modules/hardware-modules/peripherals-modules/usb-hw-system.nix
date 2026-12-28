{...}: {
  flake.nixosModules."usb-hw-system" = {pkgs, ...}: {
    # ================================================================
    # USB
    # ================================================================

    boot.kernelModules = [
      "usb_storage"
      "uas"
      "usbhid"
    ];

    users.groups.plugdev = {};

    environment.systemPackages = with pkgs; [
      usbutils
    ];
  };
}
