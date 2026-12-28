{
  config,
  lib,
  pkgs,
  nix-snapd,
  ...
}:
with lib;
let
  snap = nix-snapd.packages.${pkgs.system}.default;
  cfg = config.snap.packages;
in {
  options.snap.packages = mkOption {
    type = types.attrsOf (types.submodule {
      options = {
        channel = mkOption {
          type = types.str;
          default = "stable";
        };

        classic = mkOption {
          type = types.bool;
          default = false;
        };
      };
    });

    default = {};
  };

  config = {
    environment.systemPackages = [snap];

    systemd.services.snapd = {
      wantedBy = ["multi-user.target"];

      serviceConfig = {
        ExecStart = "${snap}/bin/snapd";
        Restart = "always";
      };
    };

    systemd.services.declarative-snap = {
      wantedBy = ["multi-user.target"];
      after = ["snapd.service"];
      requires = ["snapd.service"];

      serviceConfig.Type = "oneshot";

      script = ''
                set -e

                state="/var/lib/declarative-snap"
                old="$state/packages"
                current="$state/current"

                mkdir -p "$state"
                touch "$old"

                # Install declared packages
                ${concatStringsSep "\n" (
          mapAttrsToList (name: value: ''
            if ${snap}/bin/snap list ${name} >/dev/null 2>&1; then
              echo "Already installed: ${name}"
            else
              echo "Installing: ${name}"

              ${snap}/bin/snap install ${name} \
                --channel=${value.channel} \
                ${optionalString value.classic "--classic"}
            fi
          '')
          cfg
        )}

                # Remove previously managed packages
                # that are no longer declared.
                while read -r name; do
                  [ -z "$name" ] && continue

                  if ! grep -qx "$name" "$current" 2>/dev/null; then
                    if ${snap}/bin/snap list "$name" >/dev/null 2>&1; then
                      echo "Removing: $name"
                      ${snap}/bin/snap remove "$name"
                    fi
                  fi
                done < "$old"

                # Save current declaration
                cat > "$current" <<EOF
        ${concatStringsSep "\n" (attrNames cfg)}
        EOF

                mv "$current" "$old"
      '';
    };
  };
}
