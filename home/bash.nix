{
  config,
  pkgs,
  lib,
  ...
}:
let
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
in
{
  programs.bash = {
    enable = true;
    shellAliases = {
      ls = "eza";
      nix-forge2git = "rsync -avh --delete --exclude='.git' ~/nixos/ ~/git-repos/nix-cb/";
      yz = "yazi";
    }
    // lib.optionalAttrs isLinux {
      battery-health = "upower -i /org/freedesktop/UPower/devices/battery_BAT0";
    };
    initExtra = ''
      # eval "$(${pkgs.starship}/bin/starship init bash)"
      export EZA_CONFIG_DIR="$HOME/.config/eza"
      export EZA_ICONS_AUTO=1
    '';
  };
}
