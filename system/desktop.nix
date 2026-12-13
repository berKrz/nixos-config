{ pkgs, ... }: {
  # Auth daemon
  security.polkit.enable = true;

  # Settings DB used for GNOME apps
  programs.dconf.enable = true;

  services.gnome.gnome-keyring.enable = true;
  services.gvfs.enable = true;

  # Two backends are necessary for wlroots compositors
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk # file picker, app chooser etc.
    ];
    config.common = {
      default = "gtk";
      "org.freedesktop.impl.portal.ScreenCast" = "hyprland";
      "org.freedesktop.impl.portal.Screenshot" = "hyprland";
    };
  };

  # Wayland env vars with X11 fallback through Wayland
  # SDL left unset so different versions use its default
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland;xcb";
    GDK_BACKEND = "wayland,x11";
  };

  hardware.graphics.enable = true;

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.symbols-only
  ];

  programs.hyprland.enable = true;

  services.displayManager.noctalia-greeter.enable = true;
}
