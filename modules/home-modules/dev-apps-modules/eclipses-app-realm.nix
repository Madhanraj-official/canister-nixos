{...}: {
  flake.homeModules = {
    "eclipses-app-realm" = {pkgs, ...}: {
      home.packages = with pkgs.eclipses; [
        eclipse-java

        plugins.spotbugs
        plugins.checkstyle
        plugins.testng

        plugins.ansi-econsole
        plugins.autodetect-encoding
        plugins.vrapper
        plugins.acejump
        plugins.color-theme
        plugins.jsonedit
        plugins.yedit
      ];
    };
  };
}
