{ pkgs, ... }:

{
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
    enableBashIntegration = true;
    options = [ "--cmd" "j" ];
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
    enableBashIntegration = true;
    defaultCommand = "fd --type f --hidden --follow --exclude .git";
    changeDirWidget.command = "fd --type d --hidden --follow --exclude .git";
    colors = {
      "fg" = "#908caa";
      "bg" = "#191724";
      "hl" = "#ebbcba";
      "fg+" = "#e0def4";
      "bg+" = "#26233a";
      "hl+" = "#ebbcba";
      "border" = "#403d52";
      "header" = "#31748f";
      "gutter" = "#191724";
      "spinner" = "#f6c177";
      "info" = "#9ccfd8";
      "pointer" = "#c4a7e7";
      "marker" = "#eb6f92";
      "prompt" = "#908caa";
    };
  };

  programs.bat = {
    enable = true;
    config = {
      theme = "base16";
    };
  };

  programs.lazygit = {
    enable = true;
    settings = {
      gui = {
        theme = {
          activeBorderColor = [
            "#ebbcba"
            "bold"
          ];
          inactiveBorderColor = [ "#6e6a86" ];
          optionsTextColor = [ "#908caa" ];
          selectedLineBgColor = [ "#26233a" ];
          cherryPickedCommitBgColor = [ "#191724" ];
          cherryPickedCommitFgColor = [ "#ebbcba" ];
          unstagedChangesColor = [ "#eb6f92" ];
          defaultFgColor = [ "#e0def4" ];
          searchingActiveBorderColor = [ "#f6c177" ];
        };
      };
    };
  };
}
