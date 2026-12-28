{...}: {
  flake.nixosModules."kubernetes-tools-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      kubectl
      kubernetes-helm
      helm-ls
      kube-linter
    ];
  };
}
