{...}: {
  flake.nixosModules."lid-suspend-hw-system" = {...}: {
    # ================================================================
    # LID / SUSPEND KEYS
    # ================================================================

    services.logind.settings.Login = {
      HandleLidSwitch = "suspend";
      HandleLidSwitchExternalPower = "suspend";
      HandleLidSwitchDocked = "ignore";

      HandleSuspendKey = "suspend";
      HandleHibernateKey = "hibernate";

      # Do not suspend just because the session is idle.
      IdleAction = "ignore";
    };
  };
}
