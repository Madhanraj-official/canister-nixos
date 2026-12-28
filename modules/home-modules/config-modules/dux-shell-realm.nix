{...}: {
  flake.homeModules.dux-shell-realm = {pkgs, ...}: {
    home.packages = with pkgs; [
      # Main shell
      dux-shell
      quickshell

      # Dux companion applications
      dux-files
      dux-search
      dux-calendar
    ];
  };
}
