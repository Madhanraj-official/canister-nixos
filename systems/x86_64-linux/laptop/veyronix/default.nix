{...}: {
  flake.nixosModules."veyronix-system" = {self, ...}: {
    imports = with self.nixosModules; [
      branding-core-system
      locale-core-system

      environment-base-system

      api-testing-cli-system
      cloud-cli-system
      databases-cli-system
      devops-cli-system
      networking-cli-system
      security-cli-system
      system-cli-system
      vcs-cli-system

      api-web-tui-system
      databases-tui-system
      editors-tui-system
      file-manager-tui-system
      git-dev-tui-system
      media-tui-system
      misc-tui-system
      networking-tui-system
      security-tui-system
      system-tui-system

      firewall-security-system
      polkit-security-system
      sudo-security-system
      apparmor-security-system
      auditd-security-system
      fail2ban-security-system
      security-tools-security-system

      networkmanager-networking-system
      dns-networking-system

      font-style-system
      theme-style-system

      audio-service-system
      network-service-system
      desktop-service-system
      session-service-system
      power-profile-system

      common-window-manager-system
      gnome-window-manager-system
      hyprland-window-manager-system
      niri-window-manager-system
      sway-window-manager-system
      ly-login-manager-system

      thunar-app-system
      emulator-app-system
      game-mode-system
      game-tools-system
      gamepad-tools-system

      docker-container-system
      podman-container-system

      ada-programming-language-system
      agda-programming-language-system
      ansible-programming-language-system
      assembly-programming-language-system
      astro-programming-language-system
      bash-programming-language-system
      bazel-programming-language-system
      c-cpp-programming-language-system
      capnproto-programming-language-system
      clojure-programming-language-system
      cobol-programming-language-system
      coq-programming-language-system
      crystal-programming-language-system
      csharp-programming-language-system
      d-programming-language-system
      dart-programming-language-system
      elixir-programming-language-system
      elm-programming-language-system
      erlang-programming-language-system
      fish-programming-language-system
      fortran-programming-language-system
      fsharp-programming-language-system
      gleam-programming-language-system
      go-programming-language-system
      graphql-programming-language-system
      groovy-programming-language-system
      haskell-programming-language-system
      html-css-programming-language-system
      htmx-programming-language-system
      hyprland-programming-language-system
      java-programming-language-system
      javascript-typescript-programming-language-system
      jinja-programming-language-system
      json-programming-language-system
      julia-programming-language-system
      kcl-programming-language-system
      kotlin-programming-language-system
      latex-programming-language-system
      lean-programming-language-system
      lua-programming-language-system
      luau-programming-language-system
      markdown-programming-language-system
      nim-programming-language-system
      nix-programming-language-system
      nushell-programming-language-system
      ocaml-programming-language-system
      odin-programming-language-system
      perl-programming-language-system
      php-programming-language-system
      powershell-programming-language-system
      protobuf-programming-language-system
      purescript-programming-language-system
      python-programming-language-system
      r-programming-language-system
      racket-programming-language-system
      rego-programming-language-system
      ruby-programming-language-system
      rust-programming-language-system
      scala-programming-language-system
      slint-programming-language-system
      solidity-programming-language-system
      sql-programming-language-system
      svelte-programming-language-system
      swift-programming-language-system
      tailwind-programming-language-system
      terraform-programming-language-system
      toml-programming-language-system
      vala-programming-language-system
      vim-programming-language-system
      vue-programming-language-system
      wasm-programming-language-system
      yaml-programming-language-system
      zig-programming-language-system

      android-dev-tools-system
      build-tools-system
      container-tools-system
      database-tools-system
      debug-tools-system
      general-tools-system
      gpu-tools-system
      kubernetes-tools-system
      provisioning-tools-system
      quality-tools-system
      vcs-tools-system

      libvirt-virt-system
      qemu-virt-system
      # droidloom-virt-system
    ];

    # Host identity lives with the host system bundle.
    networking.hostName = "veyronix";
  };
}
