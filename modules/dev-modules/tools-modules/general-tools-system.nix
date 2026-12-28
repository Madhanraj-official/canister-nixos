{...}: {
  flake.nixosModules."general-tools-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        tree-sitter
        entr
        playwright
        mise
        tailscale
        unityhub
        flatpak
        appimage-run
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-beancount
        tree-sitter-caddyfile
        tree-sitter-comment
        tree-sitter-cue
        tree-sitter-csv
        tree-sitter-devicetree
        tree-sitter-diff
        tree-sitter-dot
        tree-sitter-earthfile
        tree-sitter-gdscript
        tree-sitter-http
        tree-sitter-ini
        tree-sitter-jq
        tree-sitter-pascal
        tree-sitter-passwd
        tree-sitter-pem
        tree-sitter-po
        tree-sitter-properties
        tree-sitter-query
        tree-sitter-regex
        tree-sitter-sshclientconfig
        tree-sitter-tcl
        tree-sitter-todotxt
        tree-sitter-tsq
        tree-sitter-ungrammar
        tree-sitter-v
        tree-sitter-xml
        tree-sitter-yuck
      ]);
  };
}
