{...}: {
  flake.nixosModules."microcode-hw-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # CPU MICROCODE
    # ================================================================

    # AMD microcode is enabled on x86_64 by default; the dedicated
    # `intel-hw-system` module enables the Intel image on Intel hosts.
    hardware.cpu.amd.updateMicrocode =
      lib.mkDefault pkgs.stdenv.hostPlatform.isx86_64;

    hardware.cpu.intel.updateMicrocode = lib.mkDefault false;
  };
}
