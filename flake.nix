{
  description = "Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flatpaks = {
      url = "github:in-a-dil-emma/declarative-flatpak/latest";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, home-manager, ... }@inputs:
    let
      mkHome =
        {
          system,
          username,
          homeDirectory,
          configName,
        }:
        let
          pkgs = import nixpkgs { inherit system; };
          isLinux = pkgs.stdenv.hostPlatform.isLinux;
        in
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs configName; };
          modules = [
            {
              home = {
                inherit username homeDirectory;
              };
            }
            inputs.agenix.homeManagerModules.default
            ./home/secrets.nix
            ./home/common.nix
            ./home/bash.nix
            ./home/fish.nix
            ./home/zellij.nix
            ./home/nixvim.nix
            ./home/fonts.nix
            ./home/packages.nix
            ./home/files.nix
            ./home/alacritty.nix
            ./home/kitty.nix
            ./home/starship.nix
            ./home/cli.nix
          ]
          ++ nixpkgs.lib.optionals isLinux [
            ./home/flatpak.nix
            ./home/scripts.nix
            ./home/services.nix
            ./home/fuzzel.nix
            ./home/noctalia.nix
          ];
        };
    in
    {
      homeConfigurations = {
        kiwi = mkHome {
          system = "x86_64-linux";
          username = "kiwi";
          homeDirectory = "/home/kiwi";
          configName = "kiwi";
        };
        kiwi-mac = mkHome {
          system = "aarch64-darwin";
          username = "your-mac-username";
          homeDirectory = "/Users/your-mac-username";
          configName = "kiwi-mac";
        };
      };
    };
}
