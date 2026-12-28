# profile: krythos
{
  inputs,
  self,
  ...
}: let
  system = "x86_64-linux";
  specialArgs = {inherit inputs self;};
in {
  flake.nixosConfigurations.krythos = inputs.nixpkgs.lib.nixosSystem {
    inherit system specialArgs;

    modules = [
      # ==============================================================
      # SYSTEM BUNDLE (general OS needlist)
      # ==============================================================
      self.nixosModules."krythos-system"

      # ==============================================================
      # HARDWARE
      # ==============================================================
      self.nixosModules."krythos-hardware-system"
      self.nixosModules."headless-hw-system"
      self.nixosModules."microcode-hw-system"
      self.nixosModules."cpu-governor-hw-system"
      self.nixosModules."mitigations-hw-system"
      self.nixosModules."fwupd-hw-system"
      self.nixosModules."tpm-hw-system"
      self.nixosModules."zram-hw-system"
      self.nixosModules."storage-hw-system"
      self.nixosModules."ethernet-hw-system"
      self.nixosModules."wol-hw-system"
      self.nixosModules."ups-hw-system"

      # ==============================================================
      # KERNEL
      # ==============================================================
      self.nixosModules."server-kernal-system"

      # ==============================================================
      # USERS + HOME MANAGER
      # ==============================================================
      self.nixosModules."root-user-system"
      self.nixosModules."odin-user-system"
      self.nixosModules."home-manager-system"
      self.nixosModules."odin-x86_64-krythos-linux"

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
      self.nixosModules."tmp-boot-system"

      # ==============================================================
      # BASE
      # ==============================================================
      self.nixosModules."state-base-system"
      self.nixosModules."systemd-base-system"
      self.nixosModules."base-user-system"
    ];
  };
}
