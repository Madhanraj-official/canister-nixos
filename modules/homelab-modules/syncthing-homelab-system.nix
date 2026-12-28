# Continuous peer-to-peer file sync in its own nixda nspawn container. The GUI
# is fronted by Caddy at `sync.home.arpa` / `drive.ip`. Transfer ports are
# forwarded from the host by the aggregator:
#
#   22000/tcp, 22000/udp  QUIC/TCP sync
#   21027/udp             local discovery
#
# The container has its own filesystem and a private `syncthing` account, so
# synced folders live under its `/var/lib/syncthing`. Add a
# `runtime.native.volumes` entry to share a host directory instead.
{...}: {
  flake.nixosModules."syncthing-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.syncthing = {
      id = 10;
      ports = [8384];

      runtime.native.configuration = {...}: {
        # ============================================================
        # SYNCTHING (CONTINUOUS FILE SYNC)
        # ============================================================

        services.syncthing = {
          enable = true;

          user = "syncthing";
          group = "syncthing";

          dataDir = "/var/lib/syncthing";
          configDir = "/var/lib/syncthing/.config/syncthing";

          # The host-side Caddy reaches the GUI over the container veth.
          guiAddress = "0.0.0.0:8384";

          openDefaultPorts = true;
        };
      };
    };
  };
}
