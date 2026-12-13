# Formatter for `nix fmt` (nixpkgs treefmt wrapper), also used by the formatting check in `nix flake check`
{ pkgs, ... }:
{
  runtimeInputs = with pkgs; [
    nixfmt
    stylua
    taplo
    jsonfmt
  ];

  settings = {
    tree-root-file = "flake.nix";
    on-unmatched = "info";
    formatter = {
      nixfmt = {
        command = "nixfmt";
        includes = [ "*.nix" ];
      };
      stylua = {
        command = "stylua";
        includes = [ "*.lua" ];
      };
      taplo = {
        command = "taplo";
        options = [ "format" ];
        includes = [ "*.toml" ];
      };
      jsonfmt = {
        command = "jsonfmt";
        options = [ "-w" ];
        includes = [ "*.json" ];
      };
    };
  };
}
