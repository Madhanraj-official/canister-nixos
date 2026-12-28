{...}: {
  flake.homeModules = {
    "team-communication-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        discord
        slack
        mattermost
        zoom-us
      ];
    };
  };
}
