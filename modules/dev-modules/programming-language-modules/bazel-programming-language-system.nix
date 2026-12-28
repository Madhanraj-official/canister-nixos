{...}: {
  flake.nixosModules."bazel-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      bazel
      starpls
      starlark
    ];
  };
}
