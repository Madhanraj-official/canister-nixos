{...}: {
  flake.nixosModules."homepage-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.homepage = {
      id = 20;
      ports = [8082];

      runtime.native.configuration = {...}: {
        services.homepage-dashboard = {
          enable = true;

          # Caddy proxies `dash.home.arpa` and the short `dashboard.ip` alias to
          # the container veth. Next.js rejects unknown Host headers.
          listenPort = 8082;
          allowedHosts = "dash.home.arpa,dashboard.ip,localhost:8082,127.0.0.1:8082";

          settings = {
            title = "Homelab";
            description = "Personal NixOS homelab";
            theme = "dark";
            layout = {
              Cloud = {
                style = "row";
                columns = 3;
              };
              Media = {
                style = "row";
                columns = 2;
              };
              Development = {
                style = "row";
                columns = 1;
              };
              Networking = {
                style = "row";
                columns = 2;
              };
              Monitoring = {
                style = "row";
                columns = 2;
              };
              Productivity = {
                style = "row";
                columns = 3;
              };
              Automation = {
                style = "row";
                columns = 1;
              };
              Downloads = {
                style = "row";
                columns = 1;
              };
            };
          };

          services = [
            {
              Cloud = [
                {
                  Syncthing = {
                    href = "http://sync.home.arpa";
                    description = "Peer-to-peer file sync";
                  };
                }
                {
                  Immich = {
                    href = "http://photos.home.arpa";
                    description = "Photos and videos";
                  };
                }
                {
                  Vaultwarden = {
                    href = "http://vault.home.arpa";
                    description = "Passwords";
                  };
                }
              ];
            }
            {
              Media = [
                {
                  Jellyfin = {
                    href = "http://media.home.arpa";
                    description = "Movies and TV";
                  };
                }
                {
                  Navidrome = {
                    href = "http://music.home.arpa";
                    description = "Music streaming";
                  };
                }
              ];
            }
            {
              Development = [
                {
                  Gitea = {
                    href = "http://git.home.arpa";
                    description = "Git hosting";
                  };
                }
              ];
            }
            {
              Networking = [
                {
                  "AdGuard Home" = {
                    href = "http://adguard.home.arpa";
                    description = "DNS filtering";
                  };
                }
                {
                  Headscale = {
                    href = "http://headscale.home.arpa";
                    description = "Mesh VPN control";
                  };
                }
              ];
            }
            {
              Monitoring = [
                {
                  Beszel = {
                    href = "http://beszel.home.arpa";
                    description = "Host metrics";
                  };
                }
                {
                  Homepage = {
                    href = "http://dash.home.arpa";
                    description = "This dashboard";
                  };
                }
              ];
            }
            {
              Productivity = [
                {
                  Paperless = {
                    href = "http://docs.home.arpa";
                    description = "Document archive";
                  };
                }
                {
                  Memos = {
                    href = "http://memos.home.arpa";
                    description = "Notes and scratchpad";
                  };
                }
                {
                  Actual = {
                    href = "http://budget.home.arpa";
                    description = "Personal finance";
                  };
                }
              ];
            }
            {
              Automation = [
                {
                  "Home Assistant" = {
                    href = "http://home.home.arpa";
                    description = "Smart home";
                  };
                }
              ];
            }
            {
              Downloads = [
                {
                  Aria2 = {
                    href = "http://downloads.home.arpa";
                    description = "Download manager";
                  };
                }
              ];
            }
          ];

          widgets = [
            {
              resources = {
                cpu = true;
                memory = true;
                disk = "/";
              };
            }
            {
              search = {
                provider = "duckduckgo";
                target = "_blank";
              };
            }
          ];

          bookmarks = [
            {
              Homelab = [
                {
                  NixOS = {
                    abbr = "NIX";
                    href = "https://nixos.org";
                  };
                }
              ];
            }
          ];
        };
        # The host-side Caddy reaches Homepage over the container veth.
        systemd.services.homepage-dashboard.environment.HOSTNAME = "0.0.0.0";
      };
    };
  };
}
