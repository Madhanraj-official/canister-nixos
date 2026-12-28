{...}: {
  flake.nixosModules.snap = {
    imports = [
      ../package/_snap.nix
    ];

    services.snap = {
      enable = true;
    };
    snap.packages = {
      theia-ide = {
        channel = "latest/stable";
        classic = true;
      };
    };
  };
}
