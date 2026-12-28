{...}: {
  flake.homeModules = {
    "email-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        thunderbird
      ];
    };
  };
}
