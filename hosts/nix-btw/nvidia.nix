{ ... }: {
  # NVIDIA RTX 4050 (Ada) + AMD iGPU: PRIME offload, open kernel modules
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = true;
    modesetting.enable = true; # due to Wayland

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      amdgpuBusId = "PCI:74:0:0";
      nvidiaBusId = "PCI:1:0:0";
    };

    powerManagement = {
      enable = true;
      finegrained = true; # allows GPU to fully poweroff when no app are running
    };
  };

  # GPU access inside containers (Maya/Arnold via distrobox)
  hardware.nvidia-container-toolkit.enable = true;
}
