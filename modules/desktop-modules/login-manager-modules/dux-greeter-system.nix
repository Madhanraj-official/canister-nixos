{...}: {
  flake.nixosModules.dux-greeter-system = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      dux-greeter
    ];
  };
}
