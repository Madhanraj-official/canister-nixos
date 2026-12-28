{...}: {
  flake.nixosModules."nix-daemon-nix-system" = {...}: {
    # ================================================================
    # NIX DAEMON — ADVANCED SETTINGS
    # ================================================================

    nix = {
      settings = {
        # Store / sandbox
        sandbox = true;
        auto-optimise-store = true;

        # Flakes / evaluation
        experimental-features = [
          "nix-command"
          "flakes"
          # "repl-flake"
          "auto-allocate-uids"
          "cgroups"
        ];
        eval-cache = true;
        accept-flake-config = true;
        warn-dirty = false;

        # Build scheduling
        max-jobs = "auto";
        cores = 0;
        keep-going = true;
        fallback = true;
        builders-use-substitutes = true;

        # Downloads / network
        http-connections = 50;
        connect-timeout = 10;
        download-attempts = 3;
        tarball-ttl = 3600;
        narinfo-cache-negative-ttl = 300;

        # Build result retention
        keep-outputs = false;
        keep-derivations = false;

        # Security
        trusted-users = [
          "root"
          "@wheel"
        ];
        allowed-users = ["@wheel"];

        # ------------------------------------------------------------
        # Substituters / caches
        # ------------------------------------------------------------


        substituters = [
          "https://cache.nixos.org/"
          "https://cachix.cachix.org"
          "https://nix-community.cachix.org"
          "https://hyprland.cachix.org"
          "https://nix-gaming.cachix.org"
          "https://numtide.cachix.org"
          "https://cache.nixos-cuda.org"
          "https://mirrors.ustc.edu.cn/nix-channels/store/"
          "https://devenv.cachix.org"
          "https://noctalia.cachix.org"
          "https://nixpkgs-wayland.cachix.org"
        ];
      
        trusted-public-keys = [
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          "cachix.cachix.org-1:eWNHQldwUO7G2VkjpnjDbWwy4KQ/HNxht7H4SSoMckM="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
          "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
          "numtide.cachix.org-1:2ps1kLBUWjxIneOy1Ik6cQjb41X0iXVXeHigGmycPPE="
          "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
          "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAng43rSTt8mfXyFOnyJGfPpKnpo="
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          "nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA="
        ];

      };

      # Keep daemon builds out of the interactive scheduling class.
      daemonCPUSchedPolicy = "batch";
      daemonIOSchedClass = "best-effort";
      daemonIOSchedPriority = 5;
    };
  };
}
