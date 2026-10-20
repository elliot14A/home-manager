{
  xdg.enable = true;

  xdg.configFile = {
    "eza/theme.yml".source = ../config/eza/eza.main.yml;
    "btop/themes/rose-pine.theme".source = ../config/btop/rose-pine.theme;
    "fastfetch/config.jsonc".source = ../config/fastfetch/main.fastfetch;
    "opencode/opencode.json".source = ../config/opencode/opencode.json;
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
