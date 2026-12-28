{...}: {
  flake.nixosModules."qemu-virt-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # QEMU (STANDALONE)
    # ================================================================

    environment.systemPackages = with pkgs; [
      qemu_kvm
      qemu-utils
      spice-gtk
      # virtio-win
      OVMF
      iproute2
    ];

    # ================================================================
    # KERNEL SUPPORT
    # ================================================================

    boot.kernelModules = [
      "kvm"
      "tun"
      "tap"
      "bridge"
    ];

    # Keep the QEMU package used by libvirt in sync when both modules
    # are imported.
    virtualisation.libvirtd.qemu.package = lib.mkDefault pkgs.qemu_kvm;

    programs.virt-manager.enable = true;
  };
}
