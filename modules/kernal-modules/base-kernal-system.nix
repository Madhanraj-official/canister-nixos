{...}: {
  flake.nixosModules."base-kernal-system" = {
    config,
    lib,
    pkgs,
    ...
  }: let
    cfg = config.myconfig.kernel;

    commonSysctl = {
      # ============================================================
      # DESKTOP / STORAGE BASELINE
      # ============================================================

      "fs.inotify.max_user_watches" = 524288;
      "fs.inotify.max_user_instances" = 1024;
      "fs.file-max" = 2097152;

      "vm.max_map_count" = 1048576;
      "vm.swappiness" = 10;
      "vm.vfs_cache_pressure" = 50;
      "vm.dirty_ratio" = 10;
      "vm.dirty_background_ratio" = 5;

      # Useful for recovering a hung machine.
      "kernel.sysrq" = 1;

      # ============================================================
      # CONNECTION TRACKING
      # ============================================================

      "net.netfilter.nf_conntrack_max" = 262144;
      "net.netfilter.nf_conntrack_tcp_timeout_established" = 86400;
      "net.netfilter.nf_conntrack_udp_timeout" = 60;
      "net.netfilter.nf_conntrack_udp_timeout_stream" = 180;

      # ============================================================
      # NETWORK PRIVACY / HARDENING BASELINE
      # ============================================================

      # RFC 4941 temporary IPv6 privacy addresses.
      "net.ipv6.conf.all.use_tempaddr" = 2;
      "net.ipv6.conf.default.use_tempaddr" = 2;

      # Reverse-path filtering.
      "net.ipv4.conf.all.rp_filter" = 1;
      "net.ipv4.conf.default.rp_filter" = 1;

      "net.ipv4.conf.all.accept_redirects" = 0;
      "net.ipv4.conf.default.accept_redirects" = 0;
      "net.ipv4.conf.all.send_redirects" = 0;
      "net.ipv4.conf.default.send_redirects" = 0;
      "net.ipv4.conf.all.secure_redirects" = 0;
      "net.ipv4.conf.default.secure_redirects" = 0;
      "net.ipv4.conf.all.accept_source_route" = 0;
      "net.ipv4.conf.default.accept_source_route" = 0;
      "net.ipv4.conf.all.log_martians" = 1;
      "net.ipv4.conf.default.log_martians" = 1;
      "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
      "net.ipv4.icmp_ignore_bogus_error_responses" = 1;
      "net.ipv4.tcp_syncookies" = 1;
      "net.ipv4.tcp_rfc1337" = 1;

      "net.ipv6.conf.all.accept_redirects" = 0;
      "net.ipv6.conf.default.accept_redirects" = 0;
      "net.ipv6.conf.all.accept_source_route" = 0;
      "net.ipv6.conf.default.accept_source_route" = 0;
    };
  in {
    # ==============================================================
    # INTERFACE (dependency inversion point)
    # ==============================================================

    options.myconfig.kernel.packages = lib.mkOption {
      type = lib.types.attrs;
      default = pkgs.linuxPackages;
      description = ''
        Kernel package set selected by a role kernel module. Defaults to
        nixpkgs' current LTS branch.
      '';
    };

    # ==============================================================
    # WIRING
    # ==============================================================

    config = {
      boot.kernelPackages = cfg.packages;

      boot.consoleLogLevel = 3;

      boot.kernelParams = [
        "quiet"
        "splash"
        "loglevel=3"
        "udev.log_level=3"
        "systemd.show_status=false"
        "rd.systemd.show_status=auto"
        "rd.udev.log_level=3"
        "vt.global_cursor_default=0"
      ];

      boot.blacklistedKernelModules = ["pcspkr"];

      # Priority 900 beats nixpkgs' mkDefault sysctls but still lets a
      # role or hardware module override the baseline.
      boot.kernel.sysctl = lib.mapAttrs (_: value: lib.mkOverride 900 value) commonSysctl;
    };
  };
}
