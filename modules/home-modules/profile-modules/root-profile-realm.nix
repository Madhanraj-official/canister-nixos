{...}: {
  flake.homeModules."root-profile-realm" = {pkgs, ...}: {
    home.packages = with pkgs; [
      curl
      git
      htop
      rsync
      tmux
      vim
      wget
    ];
  };
}
