{ ...}: {
  flake.nixosModules."dev-kernal-system" = {
    self,
    lib,
    pkgs,
    ...
  }: {
    imports = [
      self.nixosModules."base-kernal-system"
      self.nixosModules."hardening-kernal-system"
    ];

    myconfig.kernel = {
      packages = pkgs.linuxPackages_zen;
      hardening = "balanced";
    };

    # Profilers and JIT-heavy toolchains need unprivileged perf access.
    boot.kernel.sysctl."kernel.perf_event_paranoid" = lib.mkForce 1;

    # Avoid split-lock penalties for JIT and multi-threaded build tools.
    boot.kernelParams = ["split_lock_detect=off"];
  };
}
