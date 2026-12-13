{ pkgs, ... }: {
  home.packages = with pkgs; [
    libreoffice
    vlc
    stremio-linux-shell
    aseprite
    spotify
  ];

  programs.obs-studio = {
    enable = true;

    plugins = with pkgs.obs-studio-plugins; [
      obs-pipewire-audio-capture # audio per app
      obs-vaapi # amd hw video encoding
      obs-vkcapture # vulkan/opengl capture
    ];
  };
}
