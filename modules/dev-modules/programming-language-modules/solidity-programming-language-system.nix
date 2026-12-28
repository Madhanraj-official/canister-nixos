{...}: {
  flake.nixosModules."solidity-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      solc
      vscode-solidity-server
    ];
  };
}
