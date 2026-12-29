{ pkgs, lib, ... }:
{
  fonts.fontconfig = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    enable = true;
    defaultFonts = {
      sansSerif = [
        "Geist"
      ];
      serif = [ "Geist" ];
      monospace = [ "JetBrains Mono" ];
    };
  };

  home.packages = with pkgs; [
    geist-font
    jetbrains-mono
  ];
}
