{ ... }: {
  imports = [
    ./nix.nix
    ./base.nix
    ./services.nix
    ./desktop.nix
    ./gaming.nix
  ];
}
