{ ... }: {
  imports = [
    ./configuration.nix
    ./nvidia.nix
    ./disko.nix
    ./hardware-configuration.nix
  ];
}
