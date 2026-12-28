{...}: {
  flake.nixosModules."tailwind-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      tailwindcss-language-server
    ];
  };
}
