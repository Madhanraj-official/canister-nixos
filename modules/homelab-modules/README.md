# Homelab modules

NixOS modules for the personal homelab described in `homelab.yaml`. Most
services run in per-service `systemd-nspawn` containers (see
[nspawn architecture](#nspawn-architecture)); Caddy, Tailscale, the firewall,
and the Beszel agent stay on the host. Each file exports exactly one
`{name}-homelab-system` module and follows the repository naming rules.
Every app module owns its own `nixda.zones.private.services.<name>` entry, so
adding a service is a single-file change.

## Services

| Category | Module | Service | Backend port |
| --- | --- | --- | --- |
| Cloud | `syncthing-homelab-system` | Syncthing | `8384` |
| Cloud | `immich-homelab-system` | Immich | `2283` |
| Cloud | `vaultwarden-homelab-system` | Vaultwarden | `8222` |
| Media | `jellyfin-homelab-system` | Jellyfin | `8096` |
| Media | `navidrome-homelab-system` | Navidrome | `4533` |
| Development | `gitea-homelab-system` | Gitea | `3003` |
| Networking | `adguard-homelab-system` | AdGuard Home UI | `3000` |
| Networking | `caddy-homelab-system` | Caddy | `80` / `443` |
| Networking | `headscale-homelab-system` | Headscale | `8080` |
| Monitoring | `beszel-hub-homelab-system` | Beszel hub | `8090` |
| Monitoring | `beszel-agent-homelab-system` | Beszel agent | `45876` |
| Monitoring | `homepage-homelab-system` | Homepage | `8082` |
| Productivity | `paperless-homelab-system` | Paperless-ngx | `28981` |
| Productivity | `memos-homelab-system` | Memos | `5230` |
| Productivity | `actual-budget-homelab-system` | Actual Budget | `3007` |
| Automation | `home-assistant-homelab-system` | Home Assistant | `8123` |
| Downloads | `aria2-homelab-system` | aria2 + AriaNg | `6800` |

The exported module declares a container and the service configuration that
runs inside it. That configuration binds `0.0.0.0` because the host-side Caddy
reaches it over the container veth; the address is never exposed beyond the
host. Caddy is the only service listening on `80`/`443`.

## Caddy names

| Name | Backend |
| --- | --- |
| `adguard.home.arpa` | AdGuard Home |
| `beszel.home.arpa` | Beszel hub |
| `budget.home.arpa` | Actual Budget |
| `dash.home.arpa` | Homepage |
| `docs.home.arpa` | Paperless-ngx |
| `downloads.home.arpa` | AriaNg + aria2 `/jsonrpc` |
| `git.home.arpa` | Gitea |
| `headscale.home.arpa` | Headscale control API |
| `home.home.arpa` | Home Assistant |
| `media.home.arpa` | Jellyfin |
| `memos.home.arpa` | Memos |
| `music.home.arpa` | Navidrome |
| `photos.home.arpa` | Immich |
| `sync.home.arpa` | Syncthing |
| `vault.home.arpa` | Vaultwarden |

### Short aliases

Each service also answers to the short `*.ip` name requested for the lab:

| Alias | Service |
| --- | --- |
| `git.ip` | Gitea |
| `dashboard.ip` | Homepage |
| `media.ip`, `entertainment.ip` | Jellyfin |
| `drive.ip` | Syncthing |
| `dns.ip` | AdGuard Home |
| `monitor.ip`, `moniter.ip` | Beszel |
| `docs.ip` | Paperless-ngx |
| `notes.ip` | Memos |
| `finance.ip` | Actual Budget |
| `home.ip` | Home Assistant |
| `downloader.ip` | AriaNg / aria2 |
| `music.ip` | Navidrome |
| `vault.ip` | Vaultwarden |

`.ip` is not a public TLD. It only works if the client's resolver (AdGuard
Home, Tailscale split-DNS, or `/etc/hosts`) maps those names to the host's
LAN/tailnet address. The long `*.home.arpa` names remain the canonical ones.

`home.arpa` is not public DNS. Point clients at Tailscale MagicDNS/Headscale
DNS or add local rewrites, otherwise use the host IP with a `Host` header.

## Wiring

`systems/x86_64-linux/homelab/nexorium/default.nix` imports
`nixda-stack-homelab-system` plus `caddy-homelab-system`,
`resilience-homelab-system`, and `beszel-agent-homelab-system` on the host.

`nixda-stack-homelab-system` is the zone aggregator. It imports every
`<name>-homelab-system` app module in this directory, pins the zone network,
and turns their declarations into `containers.<name>`. To reuse a single app on
another host, import its module and provide a consumer for
`nixda.zones.<zone>.services`; to reuse the whole stack, import the aggregator.

## nspawn architecture

All server apps except Caddy, Tailscale, the host firewall, and the Beszel
agent run in one `systemd-nspawn` container each. Every app module declares its
own service under the `nixda.zones.private` schema from
`codeberg.org/nixda/nixda-stack`:

```nix
nixda.zones.private.services.gitea = {
  id = 15;
  ports = [3003];
  runtime.native.configuration = {...}: {
    services.gitea.enable = true;
    # ...
  };
};
```

`nixda-stack-homelab-system.nix` only owns the zone-wide pieces: VLAN/subnet/
port range, NAT, the static resolver, `/run/secrets`, the Syncthing port
forwards, and the `containers` generation. It does not duplicate the service
list.

| ID | Service | Address | Backend port |
| --- | --- | --- | --- |
| 10 | Syncthing | `10.100.20.10` | `8384` |
| 11 | Immich | `10.100.20.11` | `2283` |
| 12 | Vaultwarden | `10.100.20.12` | `8222` |
| 13 | Jellyfin | `10.100.20.13` | `8096` |
| 14 | Navidrome | `10.100.20.14` | `4533` |
| 15 | Gitea | `10.100.20.15` | `3003` |
| 16 | AdGuard Home | `10.100.20.16` | `3000` |
| 17 | Headscale | `10.100.20.17` | `8080` |
| 18 | Beszel hub | `10.100.20.18` | `8090` |
| 20 | Homepage | `10.100.20.20` | `8082` |
| 21 | Paperless-ngx | `10.100.20.21` | `28981` |
| 22 | Memos | `10.100.20.22` | `5230` |
| 23 | Actual Budget | `10.100.20.23` | `3007` |
| 24 | Home Assistant | `10.100.20.24` | `8123` |
| 25 | aria2 | `10.100.20.25` | `6800` |

- Each container uses `privateNetwork = true` with a veth pair: the host is
  `10.100.20.254`, the container is `10.100.20.<id>`. No VLAN trunk or bridge
  is required, so NetworkManager on the host is untouched.
- The host NATs `10.100.20.0/24` outbound (`networking.nat.internalIPs`).
- Caddy is the only HTTP entry point and proxies to `10.100.20.<id>:<port>`.
  The `*.home.arpa` vhosts remain canonical; `*.ip` is implemented with Caddy
  `serverAliases`.
- App modules describe their container only; the service configuration binds
  `0.0.0.0` so Caddy can reach it over the veth.
- Containers cannot use the host's systemd-resolved stub (`127.0.0.53`), so a
  static resolver file is bind-mounted over `/etc/resolv.conf`. It points at
  `1.1.1.1` / `9.9.9.9`; outbound traffic still goes through host NAT.
- `/run/secrets` is bind-mounted read-only at the same path, so the service
  modules keep their existing `/run/secrets/<name>` configuration.
- Syncthing's transfer ports are forwarded from the host with nspawn
  `forwardPorts`: `22000/tcp+udp` and `21027/udp`. No other service port is
  published to the LAN.

## Restart policy

`resilience-homelab-system` forces every long-lived homelab unit (Caddy,
PostgreSQL, Redis, Immich, Paperless workers, and each application service) to:

- `Restart=always`
- `RestartSec=5s`
- `StartLimitIntervalSec=0` (no restart-rate limit)

The aggregator applies the same policy to the host-side
`container@<name>.service` units, so a container that exits is brought back
without waiting for a reboot.

A crash, OOM kill, or unexpected exit comes back automatically. An explicit
`systemctl stop` is still honored; systemd will not restart a unit the operator
stopped by hand.

## Ingress policy

Only Caddy owns the public web ports. On `nexorium`, `tailscale0` is removed
from `trustedInterfaces`, so the tailnet can only reach:

- `22/tcp` (SSH)
- `80/tcp`, `443/tcp`, `443/udp` (Caddy)
- `22000/tcp+udp` and `21027/udp` (Syncthing transfer, forwarded into its
  container by nspawn)
- `41641/udp` (Tailscale)
- KDE Connect and BitTorrent ranges opened explicitly

Backends live in `10.100.20.0/24` and are reachable only from the host. Caddy
proxies every web request into that zone; the zone is not routable from the LAN
or tailnet. The Beszel agent stays on the host and its port is allowed only on
`ve-beszel-hub`, the hub's veth interface. The Jellyfin container binds
`0.0.0.0` inside its namespace, but its port is not opened on the host either.

## Secrets

Nothing sensitive is embedded in the Nix store. Provision these files with
sops-nix, agenix, or another secret manager:

| File | Contents |
| --- | --- |
| `/run/secrets/beszel-agent.env` | `KEY=ssh-ed25519 …` (hub public key) |
| `/run/secrets/vaultwarden.env` | `ADMIN_TOKEN=…`, optional `SMTP_PASSWORD=…` |
| `/run/secrets/paperless-admin-pass` | Paperless superuser password |
| `/run/secrets/aria2-rpc-token` | aria2 RPC secret |

All four are consumed by systemd as root (`EnvironmentFile` or
`LoadCredential`), so sops-nix's default root-only `0400` mode works; no
service-user `owner` override is required.

`/run/secrets` is bind-mounted read-only into every nspawn container at the same
path, so the paths above are identical on the host and inside the containers.
Create the directory before writing secrets; the homelab module already adds the
tmpfiles rule.

## Post-install notes

- **Gitea**: registration is disabled, so create the first admin inside the
  container: `machinectl shell gitea` then
  `sudo -u gitea gitea admin user create --admin --username <name> --email <mail> --random-password`.
- **Headscale**: join clients with
  `tailscale up --login-server http://headscale.home.arpa`. MagicDNS names use
  the `homelab.internal` base domain.
- **Aria2/AriaNg**: open `http://downloads.home.arpa` and set the RPC path to
  `/jsonrpc` on the same host.
- **Navidrome**: put music in the container's `/var/lib/navidrome/music` or
  change `settings.MusicFolder` to a bulk-storage mount.
- **AdGuard DNS**: port `53` is not forwarded from the host because
  systemd-resolved owns `127.0.0.53:53`. The container's resolver and UI work,
  but LAN clients cannot use it as their DNS server until a host-level `53`
  forward and a resolver handoff are added.

## Storage

Container state lives under `/var/lib/nixos-containers/<name>/`, so that path
must be included in backups. Immich, Paperless, Navidrome, and aria2 default to
`/var/lib` **inside their container**; add a nixda `runtime.native.volumes`
entry (or a `bindMounts` entry in the generator) to move media or downloads to a
host bulk-storage mount when one exists.
