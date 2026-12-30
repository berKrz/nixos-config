{ inputs, ... }: {
  imports = [
    inputs.noctalia.homeModules.default
    ./shell.nix
    ./desktop.nix
    ./dev.nix
    ./apps.nix
    ./cli.nix
    ./gaming.nix
    ./neovim.nix
  ];

  home.stateVersion = "26.05";
}
