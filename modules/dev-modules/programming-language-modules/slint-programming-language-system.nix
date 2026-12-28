{...}: {
  flake.nixosModules."slint-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      slint-lsp
    ];
  };
}
