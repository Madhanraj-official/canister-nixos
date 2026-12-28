{...}: {
  flake.nixosModules."htmx-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      htmx-lsp
    ];
  };
}
