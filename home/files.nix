{
  xdg.enable = true;

  xdg.configFile = {
    "eza/theme.yml".source = ../config/eza/eza.main.yml;
    "btop/themes/rose-pine.theme".source = ../config/btop/rose-pine.theme;
    "opencode/opencode.json".source = ../config/opencode/opencode.json;
    "pipewire/pipewire.conf.d/10-combine-bluetooth-headphones.conf".source = ../config/pipewire/10-combine-bluetooth-headphones.conf;
    "wireplumber/wireplumber.conf.d/51-bluetooth-a2dp.conf".source = ../config/wireplumber/51-bluetooth-a2dp.conf;
    "zellij" = {
      source = ../config/zellij;
      recursive = true;
      force = true;
    };
    "niri" = {
      source = ../config/niri;
      recursive = true;
      force = true;
    };
  };

  home.file."Pictures/Wallpapers" = {
    source = ../config/wallpapers;
    recursive = true;
    force = true;
  };
}
