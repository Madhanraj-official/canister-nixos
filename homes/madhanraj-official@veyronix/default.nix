{...}: let
  username = "madhanraj-official";
  version = "26.11";
  arch = "x86_64";
  hostname = "veyronix";
  os = "linux";
in {
  flake.nixosModules."${username}-${arch}-${hostname}-${os}" ={
    inputs,
    self,
    ...
  }: {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager.users."${username}" = {
      imports = with self.homeModules; [
        zsh-shell-realm
        bash-shell-realm

        ai-app-realm
        bun-app-realm
        dev-gui-app-realm
        # eclipses-app-realm
        education-app-realm
        flatpak-app-realm
        ghosty-terminal-realm
        # jetbrain-app-realm

        # Media Modules
        audio-editor-realm
        image-editor-realm
        media-downloader-realm
        screen-recording-realm
        video-editor-realm
        audio-effects-realm
        image-enhancement-realm
        media-players-realm
        screenshot-capture-realm
        video-processing-realm
        cad-modeling-realm
        image-metadata-realm
        mesh-photogrammetry-realm
        svg-graphics-realm
        daw-realm
        image-processing-realm
        music-player-realm
        three-d-creation-realm
        game-engine-realm
        image-viewer-realm
        photography-raw-realm
        three-d-printing-realm

        # Configuration
        myconfig-app-realm
        dotfiles-realm

        # Office Modules
        desktop-publishing-realm
        email-realm
        notes-management-realm
        project-management-realm
        diagrams-realm
        lightweight-office-realm
        office-suites-realm
        proton-app-realm
        document-viewer-realm
        messaging-realm
        pdf-tools-realm
        team-communication-realm

        social-fediverse-realm
        local-sharing-realm

        browser-app-realm

        system-tools-app-realm
        tools-app-realm
        trading-app-realm
        treesitter-app-realm
        utility-app-realm

        # Configs
        emacs-config-realm
        hyprland-config-realm
        caelestia-shell-realm
        dux-shell-realm
        # podman-config-realm

        # Styles
        theme-style-realm
        fonts-realm
        wayvibes-app-realm
      ];

      home = {
        stateVersion = version;
        username = username;
        homeDirectory = "/home/${username}";
      };

      programs.home-manager.enable = true;
    };
  };
}
