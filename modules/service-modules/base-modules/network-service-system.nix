{...}: {
  flake.nixosModules."network-service-system" = {...}: {
    # ================================================================
    # AVAHI / mDNS
    # ================================================================

    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;

      settings = {
        publish = {
          disable-publishing = false;
          disable-user-service-publishing = false;
          publish-addresses = true;
          publish-domain = true;
          publish-workstation = true;
        };
      };
    };
  };
}
