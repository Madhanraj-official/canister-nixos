{...}: {
  flake.nixosModules."emulator-app-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # PLAYSTATION
      libretro.swanstation
      pcsx2
      rpcs3
      shadps4

      # NINTENDO
      dolphin-emu
      cemu

      # MULTI-SYSTEM
      retroarch-full
    ];
  };
}
