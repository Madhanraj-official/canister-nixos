{...}: {
  flake.nixosModules."libvirt-virt-system" = {pkgs, ...}: {
    # ================================================================
    # LIBVIRT / KVM
    # ================================================================

    virtualisation.libvirtd = {
      enable = true;

      qemu = {
        package = pkgs.qemu_kvm;

        # Emulated TPM for Windows 11 and hardened guests.
        swtpm.enable = true;
      };

      allowedBridges = ["virbr0"];

      # Shut guests down cleanly when the host powers off.
      onShutdown = "shutdown";
    };

    # ================================================================
    # MANAGEMENT TOOLS
    # ================================================================

    programs.virt-manager.enable = true;

    environment.systemPackages = with pkgs; [
      virt-manager
      spice-gtk
      # virtio-win
    ];
  };
}
