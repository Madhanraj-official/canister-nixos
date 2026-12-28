{ ...}: {
  flake.nixosModules."nas-kernal-system" = {self,lib, ...}: {
    imports = [
      self.nixosModules."base-kernal-system"
      self.nixosModules."hardening-kernal-system"
      self.nixosModules."lts-kernal-system"
    ];

    myconfig.kernel.hardening = "hardened";

    boot.kernelModules = [
      "nfsd"
      "nfs"
      "cifs"
    ];

    # Favor write coalescing and keep swap for emergencies only.
    boot.kernel.sysctl = {
      "vm.swappiness" = lib.mkForce 1;
      "vm.dirty_ratio" = lib.mkForce 20;
      "vm.dirty_background_ratio" = lib.mkForce 5;
    };
  };
}
