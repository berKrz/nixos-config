{ pkgs, inputs, ... }: {
  # Browsers
  programs.firefox = {
    enable = true;
    package = pkgs.firefox-devedition;
  };

  home.packages = with pkgs; [
    # Browsers (flake input)
    inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Media & office
    libreoffice
    vlc
    stremio-linux-shell
    aseprite
    spotify

    # GNOME apps
    nautilus
    gnome-calculator
    gnome-disk-utility
    gnome-connections
    loupe
    file-roller
    baobab
    snapshot
    papers
  ];

  # Recording
  programs.obs-studio = {
    enable = true;

    plugins = with pkgs.obs-studio-plugins; [
      obs-pipewire-audio-capture # audio per app
      obs-vaapi # amd hw video encoding
      obs-vkcapture # vulkan/opengl capture
    ];
  };
}
