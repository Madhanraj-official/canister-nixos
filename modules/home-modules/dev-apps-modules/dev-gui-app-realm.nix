{...}: {
  flake.homeModules = {
    "dev-gui-app-realm" = {
      pkgs,
      inputs,
      ...
    }: {
      home.packages = with pkgs;
        [
          # ─────────────────────────────────────────────
          # Code editors / IDEs
          # ─────────────────────────────────────────────
          vscode
          code-cursor
          super
          zed-editor
          neovide
          # theia
          sublime4
          geany
          codeblocks
          qtcreator
          # gnome-builder
          emacsPackages.doom
          antigravity-ide
          #    redisinsight
          putty
          dbeaver-bin
          elastic
          jmeter
          wrangler
          # netlify-cli
          figma-linux
          #darling-dmg

          # ─────────────────────────────────────────────
          # Git / source control
          # ─────────────────────────────────────────────
          sublime-merge
          github-desktop
          meld
          git
          git-lfs
          lazygit

          # ─────────────────────────────────────────────
          # Embedded / hardware development
          # ─────────────────────────────────────────────
          arduino-ide
          # platformio

          # ─────────────────────────────────────────────
          # API / HTTP development
          # ─────────────────────────────────────────────
          postman
          insomnia
          curl
          httpie

          # ─────────────────────────────────────────────
          # Web security / penetration testing
          # ─────────────────────────────────────────────
          burpsuite
          wireshark
          zenmap

          # ─────────────────────────────────────────────
          # Containers
          # ─────────────────────────────────────────────
          podman-desktop
          devpod-desktop
          devcontainer
          boxbuddy
          flatpak-builder

          # ─────────────────────────────────────────────
          # Virtualization
          # ─────────────────────────────────────────────
          virt-manager
          libvirt

          # ─────────────────────────────────────────────
          # Android development / debugging
          # ─────────────────────────────────────────────
          scrcpy
          android-tools
          # genymotion

          # ─────────────────────────────────────────────
          # Kubernetes / infrastructure
          # ─────────────────────────────────────────────
          lens

          # ─────────────────────────────────────────────
          # Developer utilities
          # ─────────────────────────────────────────────
          # sentry-cli
          app-icon-preview
          # contrast
          termius

          # ─────────────────────────────────────────────
          # Debugging / comparison
          # ─────────────────────────────────────────────
          meld
        ]
        ++ [
          inputs.rscode.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
    };
  };
}
