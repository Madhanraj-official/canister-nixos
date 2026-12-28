{...}: {
  flake.nixosModules."game-tools-system" = {pkgs, ...}: {
    # ================================================================
    # STEAM
    # ================================================================

    programs.steam = {
      enable = true;

      remotePlay.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;

      #extraCompatPackages = with pkgs; [
      #  proton-ge-bin
      #];
    };

    # ================================================================
    # LAUNCHERS / COMPATIBILITY
    # ================================================================

    environment.systemPackages = with pkgs; [
      steam
      heroic
      lutris
      wineWow64Packages.full
      protonup-qt
      steam-run
      mangohud
    ];
  };
}
