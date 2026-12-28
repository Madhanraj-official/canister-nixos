{...}: {
  flake.nixosModules."bsd-kernal-system" = {self,pkgs, ...}: {
    imports = [
      self.nixosModules."base-kernal-system"
      self.nixosModules."hardening-kernal-system"
    ];

    myconfig.kernel.hardening = "hardened";

    environment.systemPackages = with pkgs; [
      libbsd
      bsdiff
      pkgsCross.x86_64-freebsd.stdenv.cc
    ];
  };
}
