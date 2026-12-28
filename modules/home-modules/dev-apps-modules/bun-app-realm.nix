{...}: {
  flake.homeModules = {
    "bun-app-realm" = {
      config,
      lib,
      pkgs,
      ...
    }: let
      bunPackages = [
        "omniroute"
        "vite"
        "vercel"
        "depcheck"
        "http-server"
        "unlighthouse"
        "turbo"
        "nx"
      ];

      bunHome = "${config.home.homeDirectory}/.bun";

      # Shared Bun environment
      bunEnv = ''
        export BUN_INSTALL="${bunHome}"
        export PATH="${bunHome}/bin:${pkgs.bun}/bin:$PATH"
        mkdir -p "$BUN_INSTALL/bin"
      '';

      # Explicitly synchronize declared global packages.
      # This is a manually executed command, NOT an activation hook.
      bunSync = pkgs.writeShellScriptBin "bun-sync-global" ''
        set -euo pipefail

        ${bunEnv}

        echo "[nix-all:bun] Installing declared global packages..."

        ${lib.concatMapStringsSep "\n" (pkg: ''
            echo "[nix-all:bun] Ensuring ${pkg}"
            "${pkgs.bun}/bin/bun" add --global "${pkg}"
          '')
          bunPackages}

        echo "[nix-all:bun] Removing undeclared global packages..."

        global_dir="$BUN_INSTALL/install/global/node_modules"

        if [ -d "$global_dir" ]; then
          for package_dir in "$global_dir"/*; do
            [ -e "$package_dir" ] || continue

            package_name="$(basename "$package_dir")"

            case "$package_name" in
              @*)
                for scoped_dir in "$package_dir"/*; do
                  [ -e "$scoped_dir" ] || continue

                  scoped_name="$package_name/$(basename "$scoped_dir")"

                  case "$scoped_name" in
                    ${lib.concatMapStringsSep "|" lib.escapeShellArg bunPackages})
                      ;;
                    *)
                      echo "[nix-all:bun] Removing $scoped_name"
                      "${pkgs.bun}/bin/bun" remove --global "$scoped_name" || {
                        echo "[nix-all:bun] WARNING: Could not remove $scoped_name"
                      }
                      ;;
                  esac
                done
                ;;

              ${lib.concatMapStringsSep "|" lib.escapeShellArg bunPackages})
                ;;

              *)
                echo "[nix-all:bun] Removing $package_name"
                "${pkgs.bun}/bin/bun" remove --global "$package_name" || {
                  echo "[nix-all:bun] WARNING: Could not remove $package_name"
                }
                ;;
            esac
          done
        fi

        echo "[nix-all:bun] Synchronization complete."
      '';

      # Updates are deliberately separate from synchronization.
      bunUpdate = pkgs.writeShellScriptBin "bun-update-global" ''
        set -euo pipefail

        ${bunEnv}

        echo "[nix-all:bun] Updating global packages..."
        "${pkgs.bun}/bin/bun" update --global --latest

        echo "[nix-all:bun] Update complete."
      '';
    in {
      home.packages = [
        pkgs.bun
        bunSync
        bunUpdate
      ];

      home.sessionPath = [
        "${bunHome}/bin"
      ];

      # No network operations during Home Manager activation.
    };
  };
}
