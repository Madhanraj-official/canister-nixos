{...}: {
  flake.nixosModules."sql-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        sqlite
        duckdb
        sqls
        sqlfluff
        postgres-language-server
        mongodb-tools
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-sql
        tree-sitter-prisma
      ]);
  };
}
