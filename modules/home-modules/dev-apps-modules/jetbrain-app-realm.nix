{...}: {
  flake.homeModules = {
    "jetbrain-app-realm" = {pkgs, ...}:
      # let
      # android = pkgs.androidenv.composeAndroidPackages {
      #   includeEmulator = true;
      #   includeSystemImages = false;
      #   includeNDK = false;
      #   includeCmake = false;
      #   platformVersions = [];
      #   buildToolsVersions = [];
      # };
      # in
      {
        home.packages = with pkgs; [
          # ================================================================
          # JETBRAINS IDEs
          # ================================================================

          jetbrains.idea
          jetbrains.clion
          jetbrains.rider
          jetbrains.pycharm
          jetbrains.webstorm
          jetbrains.ruby-mine
          jetbrains.rust-rover

          # jetbrains.mps
          # jetbrains.gateway

          # ================================================================
          # JETBRAINS TOOLING
          # ================================================================

          # jetbrains-toolbox
          jetbrains-runner

          # ================================================================
          # JETBRAINS RUNTIME
          # ================================================================

          jetbrains.jdk
          jetbrains.jcef

          # ================================================================
          # ANDROID DEVELOPMENT
          # ================================================================

          android-studio
          # androidenv.androidPkgs.emulator
          # android.androidsdk
          # android.platform-tools

          # ================================================================
          # FONTS
          # ================================================================

          # jetbrains-mono
          # nerd-fonts.jetbrains-mono
        ];
      };
  };
}
