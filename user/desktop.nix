{
  pkgs,
  config,
  configDir,
  ...
}:
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    package = null;
    portalPackage = null;
    systemd.enable = true;

    # Everything else lives in user/hyprland/ (live-editable, see below)
    extraConfig = ''
      require("config.main")
    '';
  };

  # ~/.config/hypr/config -> user/hyprland/ (one link; all Lua files live, new files need no rebuild)
  xdg.configFile."hypr/config".source =
    config.lib.file.mkOutOfStoreSymlink "${configDir}/user/hyprland";

  xdg.configFile."noctalia/palettes/My Custom Palette.json".source =
    config.lib.file.mkOutOfStoreSymlink "${configDir}/user/noctalia/palette.json";

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  # Single live-editable config; Noctalia hot-reloads edits to the link target
  xdg.configFile."noctalia/config.toml".source =
    config.lib.file.mkOutOfStoreSymlink "${configDir}/user/noctalia/config.toml";

  services.hyprpolkitagent.enable = true;

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 20;
  };

  home.sessionVariables = {
    HYPRCURSOR_THEME = "Adwaita";
    HYPRCURSOR_SIZE = "20";
  };

  home.packages = with pkgs; [
    hyprpicker
    mpvpaper
  ];
}
