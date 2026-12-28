{...}: {
  flake.nixosModules."terraform-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        terraform
        terraform-ls
        tflint
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-hcl
      ]);
  };
}
