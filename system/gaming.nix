{ pkgs, ... }: {
  # Launchers
  programs.steam = {
    enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
  };

  environment.systemPackages = [
    (pkgs.heroic.override {
      extraPkgs = ps: [
        ps.gamemode
        ps.gamescope
        ps.mangohud
      ];
    })
  ];

  # 32-bit GL/Vulkan drivers for 32-bit games (Steam/Proton and Heroic/Wine)
  hardware.graphics.enable32Bit = true;

  # Performance / compositing
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  # Controllers
  hardware.steam-hardware.enable = true;
  services.udev.packages = [ pkgs.game-devices-udev-rules ];
}
