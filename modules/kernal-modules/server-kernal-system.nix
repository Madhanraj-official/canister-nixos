{ ...}: {
  flake.nixosModules."server-kernal-system" = {self, ...}: {
    imports = [
      self.nixosModules."base-kernal-system"
      self.nixosModules."hardening-kernal-system"
      self.nixosModules."lts-kernal-system"
    ];

    myconfig.kernel.hardening = "strict";

    # Audit every syscall from early boot.
    boot.kernelParams = ["audit=1"];

    # Container / VPN networking.
    boot.kernelModules = [
      "br_netfilter"
      "tun"
    ];

    boot.kernel.sysctl = {
      "net.bridge.bridge-nf-call-iptables" = 1;
      "net.bridge.bridge-nf-call-ip6tables" = 1;
    };
  };
}
