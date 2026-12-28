{...}: {
  flake.nixosModules."vcs-tools-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      jujutsu
      mercurial
    ];
  };
}
