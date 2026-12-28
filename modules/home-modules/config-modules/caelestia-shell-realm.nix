{...}: {
  flake.homeModules.caelestia-shell-realm = {inputs, ...}: let
    terminal-emulater = "kitty";
    file-explorer = "thunar";

    wallpaper-dir = "/home/madhanraj-official/minimalistic-wallpaper";
  in {
    imports = [
      inputs.caelestia-shell.homeManagerModules.default
    ];

    programs.caelestia = {
      enable = false;

      systemd.enable = false;

      cli = {
        enable = true;
      };

      settings = {
        appearance = {
          transparency.enabled = true;
        };

        general = {
          apps = {
            terminal = [terminal-emulater];
            explorer = [file-explorer];
          };
        };

        paths.wallpaperDir = wallpaper-dir;
      };
    };
  };
}
