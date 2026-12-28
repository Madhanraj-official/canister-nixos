{...}: {
  flake.nixosModules."hardening-kernal-system" = {
    config,
    lib,
    ...
  }: let
    cfg = config.myconfig.kernel;

    hardeningParams = [
      "init_on_alloc=1"
      "randomize_kstack_offset=on"
      "slab_nomerge"
      "vsyscall=none"
      "debugfs=off"
    ];

    strictParams =
      hardeningParams
      ++ [
        "init_on_free=1"
        "page_alloc.shuffle=1"
      ];

    hardenedSysctl = {
      "kernel.kptr_restrict" = 2;
      "kernel.dmesg_restrict" = 1;
      "kernel.kexec_load_disabled" = 1;
      "kernel.yama.ptrace_scope" = 2;
      "kernel.unprivileged_bpf_disabled" = 2;
      "kernel.perf_event_paranoid" = 3;

      "net.core.bpf_jit_harden" = 2;

      "fs.protected_hardlinks" = 1;
      "fs.protected_symlinks" = 1;
      "fs.protected_fifos" = 2;
      "fs.protected_regular" = 2;
      "fs.suid_dumpable" = 0;
    };

    profiles = {
      # Performance-first: still restricts kernel address leaks and kexec,
      # but allows ptrace and unprivileged BPF for game tooling.
      relaxed = {
        params = [];
        sysctl = {
          "kernel.kptr_restrict" = 1;
          "kernel.dmesg_restrict" = 0;
          "kernel.kexec_load_disabled" = 1;
          "kernel.yama.ptrace_scope" = 0;
          "kernel.unprivileged_bpf_disabled" = 0;
          "kernel.perf_event_paranoid" = 2;
          "net.core.bpf_jit_harden" = 0;
        };
        protectKernelImage = false;
        forcePageTableIsolation = false;
      };

      # General workstation: sensible hardening without blocking normal
      # debugging and development tools.
      balanced = {
        params = hardeningParams;
        sysctl = {
          "kernel.kptr_restrict" = 2;
          "kernel.dmesg_restrict" = 1;
          "kernel.kexec_load_disabled" = 1;
          "kernel.yama.ptrace_scope" = 1;
          "kernel.unprivileged_bpf_disabled" = 1;
          "kernel.perf_event_paranoid" = 2;
          "net.core.bpf_jit_harden" = 2;
        };
        protectKernelImage = true;
        forcePageTableIsolation = true;
      };

      # Homelab / NAS: admin-only ptrace, hardened BPF and fs protections.
      hardened = {
        params = strictParams;
        sysctl = hardenedSysctl;
        protectKernelImage = true;
        forcePageTableIsolation = true;
      };

      # Internet-facing servers: hardened plus anti-ARP-spoofing and
      # unprivileged userfaultfd disabled.
      strict = {
        params = strictParams;
        sysctl =
          hardenedSysctl
          // {
            "vm.unprivileged_userfaultfd" = 0;
            "net.ipv4.conf.all.arp_ignore" = 1;
            "net.ipv4.conf.all.arp_announce" = 2;
          };
        protectKernelImage = true;
        forcePageTableIsolation = true;
      };
    };

    profile = profiles.${cfg.hardening};
  in {
    # ==============================================================
    # INTERFACE (dependency inversion point)
    # ==============================================================

    options.myconfig.kernel.hardening = lib.mkOption {
      type = lib.types.enum [
        "relaxed"
        "balanced"
        "hardened"
        "strict"
      ];
      default = "balanced";
      description = ''
        Kernel hardening profile. Role kernel modules select the level
        appropriate for the machine's purpose.
      '';
    };

    # ==============================================================
    # WIRING
    # ==============================================================

    config = {
      boot.kernelParams = profile.params;

      # Priority 900 beats nixpkgs' mkDefault values while allowing a
      # role or hardware module to override the profile.
      boot.kernel.sysctl = lib.mapAttrs (_: value: lib.mkOverride 900 value) profile.sysctl;

      security.protectKernelImage = lib.mkDefault profile.protectKernelImage;
      security.forcePageTableIsolation = lib.mkDefault profile.forcePageTableIsolation;
    };
  };
}
