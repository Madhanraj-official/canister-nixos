{...}: {
  flake.homeModules."admin-profile-realm" = {pkgs, ...}: {
    home.packages = with pkgs; [
      btop
      curl
      git
      htop
      jq
      rsync
      tmux
      unzip
      vim
      wget
      yq-go
    ];
  };
}
