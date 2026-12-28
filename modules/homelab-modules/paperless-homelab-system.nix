#   /run/secrets/paperless-admin-pass
#
# State lives in the container's `/var/lib/paperless`. Add a
# `runtime.native.volumes` entry for bulk storage, for example:
#
#   volumes = [
#     "/mnt/storage/paperless/media:/var/lib/paperless/media"
#     "/mnt/storage/paperless/consume:/var/lib/paperless/consume"
#   ];
{inputs, ...}: {
  flake.nixosModules."paperless-homelab-system" = {...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.paperless = {
      id = 21;
      ports = [28981];

      runtime.native.configuration = {...}: {
        # ============================================================
        # PAPERLESS-NGX (OCR DOCUMENT ARCHIVE)
        # ============================================================

        services.paperless = {
          enable = true;

          # The host-side Caddy reaches Paperless over the container veth.
          address = "0.0.0.0";
          port = 28981;

          mediaDir = "/var/lib/paperless/media";
          consumptionDir = "/var/lib/paperless/consume";

          passwordFile = "/run/secrets/paperless-admin-pass";

          settings = {
            PAPERLESS_URL = "http://docs.home.arpa";
            PAPERLESS_OCR_LANGUAGE = "eng";
            PAPERLESS_TIME_ZONE = "Asia/Kolkata";
          };
        };
      };
    };
  };
}
