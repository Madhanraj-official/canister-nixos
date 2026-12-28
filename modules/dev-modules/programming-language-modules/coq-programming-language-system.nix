{...}: {
  flake.nixosModules."coq-programming-language-system" = {
    pkgs,
    lib,
    ...
  }: {
    environment.systemPackages = with pkgs;
      [
        rocq-core
      ]
      # The language server is marked broken in some nixpkgs pins. Include it
      # only when it is buildable so profile evaluation never fails on it.
      ++ lib.optional (!rocqPackages.vsrocq-language-server.meta.broken)
      rocqPackages.vsrocq-language-server;
  };
}
