{...}: {
  flake.homeModules = {
    "notes-management-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        joplin-desktop
        obsidian
        zettlr
        qownnotes
      ];
    };
  };
}
