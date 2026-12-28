{...}: {
  flake.nixosModules."quality-tools-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # semgrep
      bandit
      codespell
      vale
      ispell
      harper
      languagetool
      cspell
      actionlint
    ];
  };
}
