{...}: {
  flake.nixosModules."homelab-kernal-system" = {self,...}:{
    imports = [
      self.nixosModules."base-kernal-system"
      self.nixosModules."hardening-kernal-system"
      self.nixosModules."lts-kernal-system"
    ];

    myconfig.kernel.hardening = "hardened";

    boot.kernelParams = ["audit=1"];

    boot.kernelModules = [
      "br_netfilter"
      "vhost_net"
      "tun"
    ];

    boot.kernel.sysctl = {
      "net.ipv4.ip_forward" = 1;
      "net.bridge.bridge-nf-call-iptables" = 1;
      "net.bridge.bridge-nf-call-ip6tables" = 1;
    };
  };
}
