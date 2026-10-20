{ inputs, ... }:
{
  imports = [
    inputs.nixvim.homeModules.nixvim
    ../modules/nixvim/default.nix
  ];

  programs.nixvim.nixpkgs.source = inputs.nixpkgs;
}
