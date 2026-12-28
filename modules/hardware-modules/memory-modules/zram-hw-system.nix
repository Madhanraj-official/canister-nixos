{...}: {
  flake.nixosModules."zram-hw-system" = {...}: {
    # ================================================================
    # ZRAM COMPRESSED SWAP
    # ================================================================

    zramSwap = {
      enable = true;
      algorithm = "zstd";
      memoryPercent = 25;
      priority = 100;
    };

    # ================================================================
    # VM TUNING FOR ZRAM
    # ================================================================

    boot.kernel.sysctl = {
      # ZRAM works best with small page clusters.
      "vm.page-cluster" = 0;
      "vm.watermark_boost_factor" = 0;
      "vm.watermark_scale_factor" = 125;
    };
  };
}
