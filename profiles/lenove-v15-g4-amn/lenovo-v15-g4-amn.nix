# profile: veyronix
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

    veyronix-system

    # ==============================================================
    # HARDWARE
    # ==============================================================

    lenovo-v15-g4-amn-hardware-configuration
    lenovo-hw-system

    amd-hw-system
    readon-hw-system
    microcode-hw-system
    cpu-governor-hw-system
    mitigations-hw-system
    power-hw-system
    fwupd-hw-system
    tpm-hw-system
    zram-hw-system
    storage-hw-system
    ethernet-hw-system
    wifi-hw-system
    bluetooth-hw-system
    wol-hw-system
    keyboard-hw-system
    mouse-hw-system
    touchpad-hw-system
    usb-hw-system
    webcam-hw-system
    lid-suspend-hw-system
    thermal-hw-system
    battery-hw-system

    # ==============================================================
    # VIRTUALISATION
    # ==============================================================

    # libvirt-virt-system
    # qemu-virt-system
    # incus-virt-system

    # ==============================================================
    # KERNEL
    # ==============================================================

    dev-kernal-system

    # ==============================================================
    # USERS + HOME MANAGER
    # ==============================================================

    root-user-system
    madhanraj-official-user-system
    home-manager-system
    madhanraj-official-x86_64-veyronix-linux

    # ==============================================================
    # NIX
    # ==============================================================

    nixpkgs-nix-system
    nix-daemon-nix-system
    nix-gc-nix-system
    nix-overlays-system

    # ==============================================================
    # BOOT
    # ==============================================================

    grub-boot-system
    plymouth-boot-system

    # ==============================================================
    # BASE
    # ==============================================================

    state-base-system
    systemd-base-system
    base-user-system
  ];

  input_modules = with inputs; [
    # ==============================================================
    # FLAKE MODULES
    # ==============================================================
    qylock.nixosModules.default
    nix-snapd.nixosModules.default
  ];
in {
  flake.nixosConfigurations.lenovo-v15-g4-amn = inputs.nixpkgs.lib.nixosSystem {
    inherit system specialArgs;

    modules = config_modules ++ input_modules;
  };
}
