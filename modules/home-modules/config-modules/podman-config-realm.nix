{...}: {
  flake.homeModules = {
    "podman-config-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        podman
        podman-compose
      ];

      # systemd.user.services.podman = {
      #   Unit = {
      #     Description = "Podman API Service";
      #     After = ["default.target"];
      #   };
      #
      #   Service = {
      #     ExecStart = "${pkgs.podman}/bin/podman system service --time=0 unix:%t/podman/podman.sock";
      #     Restart = "on-failure";
      #   };
      #
      #   Install = {
      #     WantedBy = ["default.target"];
      #   };
      # };
    };
  };
}
