{ hostname, ... }:
{
  networking.hostName = hostname;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };
  services.blueman.enable = true;

  system.stateVersion = "26.05";
}
