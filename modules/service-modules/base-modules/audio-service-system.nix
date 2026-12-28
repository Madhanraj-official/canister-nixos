{...}: {
  flake.nixosModules."audio-service-system" = {...}: {
    # ================================================================
    # AUDIO — PIPEWIRE
    # ================================================================

    services.pulseaudio.enable = false;

    services.pipewire = {
      enable = true;

      alsa.enable = true;
      alsa.support32Bit = true;

      pulse.enable = true;

      wireplumber.enable = true;
    };

    # Realtime scheduling for audio threads.
    security.rtkit.enable = true;
  };
}
