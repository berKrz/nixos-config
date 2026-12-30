{ pkgs, username, ... }: {
  # Boot
  boot.loader.systemd-boot.enable = true;
  # Cap boot menu entries (and kernels/initrds kept on the 512M ESP)
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # Locale & time
  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "en_US.UTF-8";
  # Keyboard layout for text consoles (TTYs) only;
  # Hyprland's layouts (us + br abnt2) are in user/hyprland/input.lua
  console.keyMap = "us";

  # Networking
  networking.networkmanager.enable = true;
  networking.networkmanager.insertNameservers = [
    "1.1.1.1"
    "8.8.8.8"
  ];

  # User & shell
  programs.zsh.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
      "input"
      "podman"
      "docker"
    ];
    subUidRanges = [
      {
        startUid = 100000;
        count = 65536;
      }
    ];
    subGidRanges = [
      {
        startGid = 100000;
        count = 65536;
      }
    ];
  };
}
