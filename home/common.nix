{
  pkgs,
  lib,
  inputs,
  ...
}:

let
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
in
{
  home = {
    stateVersion = "25.11";
    sessionVariables = {
      EZA_CONFIG_DIR = "$HOME/.config/eza";
      EZA_ICONS_AUTO = "1";
    };
  };

  xdg.mimeApps = lib.mkIf isLinux {
    enable = true;
    defaultApplications = {
      "text/html" = [ "app.zen_browser.zen.desktop" ];
      "application/xhtml+xml" = [ "app.zen_browser.zen.desktop" ];
      "x-scheme-handler/http" = [ "app.zen_browser.zen.desktop" ];
      "x-scheme-handler/https" = [ "app.zen_browser.zen.desktop" ];
      "x-scheme-handler/about" = [ "app.zen_browser.zen.desktop" ];
      "x-scheme-handler/unknown" = [ "app.zen_browser.zen.desktop" ];
    };
  };

  programs.home-manager.enable = true;

  dconf = lib.mkIf isLinux {
    enable = true;
    settings = {
      "org/virt-manager/virt-manager/connections" = {
        autoconnect = [ "qemu:///system" ];
        uris = [ "qemu:///system" ];
      };
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        email = "akshithkatkuri14@gmail.com";
        name = "elliot14A@nixos";
      };
      init.defaultBranch = "main";
      push.autoSetupRemote = true;
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        ServerAliveInterval = 60;
        ServerAliveCountMax = 3;
      }
      // lib.optionalAttrs (!isLinux) {
        AddKeysToAgent = "yes";
        UseKeychain = "yes";
        IgnoreUnknown = "UseKeychain";
      };
      "github.com" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = "~/.ssh/github_ed25519";
        IdentitiesOnly = true;
      };
      "gaur-stag" = {
        HostName = "178.104.228.8";
        User = "root";
        IdentityFile = "~/.ssh/gaur-deployments/gaur_hetzner_ed25519";
        IdentitiesOnly = true;
      };
    };
  };

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "rose-pine";
      theme_background = true;
      truecolor = true;
    };
  };
}
