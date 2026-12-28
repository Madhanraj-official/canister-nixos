{...}: {
  flake.nixosModules."waydroid-virt-system" = {pkgs, ...}: {
    # ================================================================
    # WAYDROID
    # ================================================================

    virtualisation.waydroid = {
      enable = true;
      package = pkgs.waydroid-nftables;
    };

    environment.systemPackages = with pkgs; [
      waydroid-helper
    ];

    # ================================================================
    # ANDROID / KVM
    # ================================================================

    virtualisation.libvirtd.enable = true;
  };
}
