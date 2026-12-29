{ pkgs, ... }:
let
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
in
{
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
    enableBashIntegration = true;
    options = [ "--cmd" "cd" ];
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

  programs.fastfetch = {
    enable = true;
    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
      logo = {
        source = if isLinux then "cachyos" else "macos";
      };
      display = {
        separator = " : ";
      };
      modules = [
        {
          type = "colors";
          symbol = "circle";
        }
        "break"
        {
          type = "os";
          key = "    OS";
          keyColor = "38;5;19";
        }
        {
          type = "kernel";
          key = "   Kernel";
          keyColor = "97";
        }
        {
          type = "title";
          key = "   User";
          keyColor = "38;5;250";
        }
        {
          type = "packages";
          key = "  󰏗 Packages";
          keyColor = "34";
        }
        {
          type = "display";
          key = "  󱍜 Display";
          keyColor = "38;5;208";
        }
        {
          type = "wm";
          key = "   WM ";
          keyColor = "38;5;81";
        }
        {
          type = "terminal";
          key = "   Terminal";
          keyColor = "90";
        }
        {
          type = "media";
          key = "  󰝚  Music";
          keyColor = "34";
        }
        {
          type = "command";
          key = "  󱦟 OS Age ";
          keyColor = "31";
          text =
            if isLinux then
              "birth_install=$(stat -c %W /); current=$(date +%s); time_progression=$((current - birth_install)); days_difference=$((time_progression / 86400)); echo $days_difference days"
            else
              "birth_install=$(/usr/bin/stat -f %B /); if [ \"$birth_install\" -gt 0 ]; then current=$(date +%s); echo $(((current - birth_install) / 86400)) days; else echo unknown; fi";
        }
        {
          type = "uptime";
          key = "  ";
          keyColor = "34";
        }
        {
          type = "cpu";
          format = "{1}";
          key = "   CPU";
          keyColor = "38;5;118";
        }
        {
          type = "gpu";
          format = "{2}";
          key = "    GPU";
          keyColor = "38;5;220";
        }
        {
          type = "memory";
          key = "    Memory";
          keyColor = "38;5;99";
        }
        {
          type = "battery";
          key = "    Battery";
          keyColor = "38;5;228";
        }
        "break"
        {
          type = "custom";
          format = "    Codeberg : sensei";
        }
        "break"
        {
          type = "colors";
          symbol = "circle";
        }
        "break"
      ];
    };
  };
}
