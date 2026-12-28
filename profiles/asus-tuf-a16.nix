# profile: canister
{
  inputs,
  self,
  ...
}: let
  system = "x86_64-linux";
  specialArgs = {inherit inputs self;};
in {
  flake.nixosConfigurations.canister = inputs.nixpkgs.lib.nixosSystem {
    inherit system specialArgs;

    modules = [
      # ==============================================================
      # FLAKE MODULES
      # ==============================================================
      inputs.qylock.nixosModules.default
      inputs.nix-snapd.nixosModules.default

      # ==============================================================
      # SYSTEM BUNDLE (general OS needlist)
      # ==============================================================
      self.nixosModules."canister-system"

      # ==============================================================
      # HARDWARE
      # ==============================================================
      self.nixosModules."asus-tuf-a16-hardware-system"
      self.nixosModules."asus-tuf-hw-system"
      self.nixosModules."amd-hw-system"
      self.nixosModules."nvidia-hw-system"
      self.nixosModules."readon-hw-system"
      self.nixosModules."microcode-hw-system"
      self.nixosModules."cpu-governor-hw-system"
      self.nixosModules."mitigations-hw-system"
      self.nixosModules."power-hw-system"
      self.nixosModules."fwupd-hw-system"
      self.nixosModules."tpm-hw-system"
      self.nixosModules."zram-hw-system"
      self.nixosModules."storage-hw-system"
      self.nixosModules."ethernet-hw-system"
      self.nixosModules."wifi-hw-system"
      self.nixosModules."bluetooth-hw-system"
      self.nixosModules."wol-hw-system"
      self.nixosModules."keyboard-hw-system"
      self.nixosModules."mouse-hw-system"
      self.nixosModules."touchpad-hw-system"
      self.nixosModules."usb-hw-system"
      self.nixosModules."webcam-hw-system"
      self.nixosModules."lid-suspend-hw-system"
      self.nixosModules."thermal-hw-system"
      self.nixosModules."gamepad-hw-system"
      self.nixosModules."battery-hw-system"

      # ==============================================================
      # KERNEL
      # ==============================================================
      self.nixosModules."game-kernal-system"

      # ==============================================================
      # USERS + HOME MANAGER
      # ==============================================================
      self.nixosModules."root-user-system"
      self.nixosModules."madhanraj-official-user-system"
      self.nixosModules."gustrue-official-user-system"
      self.nixosModules."home-manager-system"
      self.nixosModules."madhanraj-official-x86_64-canister-linux"
      self.nixosModules."gustrue-official-x86_64-canister-linux"

      # ==============================================================
      # NIX
      # ==============================================================
      self.nixosModules."nixpkgs-nix-system"
      self.nixosModules."nix-daemon-nix-system"
      self.nixosModules."nix-gc-nix-system"

      # ==============================================================
      # BOOT
      # ==============================================================
      self.nixosModules."grub-boot-system"
      self.nixosModules."plymouth-boot-system"
      self.nixosModules."tmp-boot-system"

      # ==============================================================
      # BASE
      # ==============================================================
      self.nixosModules."state-base-system"
      self.nixosModules."systemd-base-system"
      self.nixosModules."base-user-system"

      # ==============================================================
      # GAMES
      # ==============================================================
      self.nixosModules."game-tools-system"
      self.nixosModules."game-mode-system"
      self.nixosModules."gamepad-tools-system"
      self.nixosModules."emulator-app-system"
    ];
  };
}
