{...}: {
  flake.nixosModules."protobuf-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        protobuf
        buf
        protobuf-language-server
        protobufc
        protoc-gen-go
        protoc-gen-go-grpc
        protoc-gen-connect-go
        protoc-gen-go-vtproto
        protoc-gen-go-ttrpc
        grpc-gateway
        protoc-gen-entgrpc
        protoc-gen-rust
        protoc-gen-prost
        protoc-gen-prost-serde
        protoc-gen-prost-crate
        protoc-gen-tonic
        protoc-gen-rust-grpc
        protoc-gen-grpc-java
        protoc-gen-js
        protoc-gen-es
        protoc-gen-grpc-web
        grpc-tools
        protoc-gen-dart
        mypy-protobuf
        python314Packages.grpclib
        protoc-gen-elixir
        protoc-gen-twirp_php
        perl5Packages.GoogleProtocolBuffers
        ocamlPackages.ocaml-protoc-plugin
        protoc-gen-twirp_typescript
        protoc-gen-validate
        protoc-gen-lint
        protoc-gen-doc
        protoc-go-inject-tag
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-proto
        tree-sitter-thrift
      ]);
  };
}
