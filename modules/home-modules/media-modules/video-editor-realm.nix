{...}: {
  flake.homeModules = {
    "video-editor-realm" = {pkgs, ...}: 
    let
      davinci-resolve-override = pkgs.davinci-resolve.overrideAttrs (old: {
        postInstall = (old.postInstall or "") + ''
          desktop_dir="$out/share/applications"
    
          for desktop in "$desktop_dir"/*.desktop; do
            [ -f "$desktop" ] || continue
    
            substituteInPlace "$desktop" \
              --replace-fail \
                'Exec=' \
                'Exec=env QT_QPA_PLATFORM=xcb '
          done
        '';
      });
    
    in {
      home.packages = with pkgs; [
        kdePackages.kdenlive
        davinci-resolve-override
        shotcut
        pitivi
        flowblade
        losslesscut
        avidemux
        filmcraft
        
      ];
    };
  };
}
