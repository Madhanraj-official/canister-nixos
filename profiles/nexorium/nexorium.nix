# profile: nexorium
# ISO
{
  inputs,
  self,
  ...
}: let
  system = "x86_64-linux";
  specialArgs = {inherit inputs self;};

  config_modules = with self.nixosModules; [
    # ==============================================================
    # SYSTEM BUNDLE (general OS needlist)
    # ==============================================================
    nexorium-system
    nix-iso-build-system
    ({lib, ...}: {
      boot.kernel.sysctl."vm.overcommit_memory" = lib.mkForce "1";
    })
    # ==============================================================
    # HARDWARE
    # ==============================================================
    # nexorium-hardware-system
    nexorium-hardware-configuration
    headless-hw-system
    microcode-hw-system
    cpu-governor-hw-system
    mitigations-hw-system
    fwupd-hw-system
    tpm-hw-system
    zram-hw-system
    storage-hw-system
    ethernet-hw-system
    wol-hw-system
    ups-hw-system

    # ==============================================================
    # VIRTUALISATION
    # ==============================================================
    libvirt-virt-system
    qemu-virt-system
    incus-virt-system

    # ==============================================================
    # KERNEL
    # ==============================================================
    # homelab-kernal-system

    # ==============================================================
    # USERS + HOME MANAGER
    # ==============================================================
    root-user-system
    celestial-user-system
    home-manager-system
    celestial-x86_64-nexorium-linux

    # ==============================================================
    # NIX
    # ==============================================================
    nixpkgs-nix-system
    nix-daemon-nix-system
    nix-gc-nix-system

    # ==============================================================
    # BOOT
    # ==============================================================
    # grub-boot-system
    # tmp-boot-system

    # ==============================================================
    # BASE
    # ==============================================================
    state-base-system
    systemd-base-system
    base-user-system
  ];
in {
  flake.nixosConfigurations.nexorium-iso = inputs.nixpkgs.lib.nixosSystem {
    inherit system specialArgs;

    modules = config_modules;
  };
}
