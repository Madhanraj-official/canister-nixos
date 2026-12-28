{...}: {
  flake.homeModules = {
    "game-engine-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        godot # 3D/2D Game Engine
      ];
    };
  };
}
