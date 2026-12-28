{
  ...
}: {
  flake.nixosModules."game-kernal-system" = {...}: {
    self,
    inputs,
    lib,
    pkgs,
    ...
  }: {
    imports = [
      self.nixosModules."base-kernal-system"
      self.nixosModules."hardening-kernal-system"
    ];

    assertions = [
      {
        assertion = pkgs.stdenv.hostPlatform.isx86_64;
        message = "game-kernal-system requires an x86_64 host; CachyOS kernels are not published for this platform.";
      }
    ];

    myconfig.kernel = {
      packages = lib.mkIf pkgs.stdenv.hostPlatform.isx86_64 (
        inputs.nix-cachyos-kernel.legacyPackages.${pkgs.stdenv.hostPlatform.system}."linuxPackages-cachyos-bore"
      );
      hardening = "relaxed";
    };

    # Gaming / low-latency kernel policy.
    boot.kernelParams = [
      "preempt=full"
      "split_lock_detect=off"
      "transparent_hugepage=madvise"
      "amd_pstate=active"
      "nowatchdog"
    ];

    # Wine/Proton and some engines map large address ranges.
    boot.kernel.sysctl."vm.max_map_count" = lib.mkForce 2147483642;
  };
}
