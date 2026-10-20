{ pkgs, ... }:

{
  xdg.configFile."noctalia/config.toml" = {
    source = (pkgs.formats.toml { }).generate "noctalia-config.toml" {
      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Rosé Pine";
      };

      wallpaper = {
        enabled = true;
        fill_mode = "crop";
        directory = "/home/kiwi/Pictures/Wallpapers";
        transition = [
          "fade"
          "wipe"
          "disc"
          "stripes"
          "zoom"
          "honeycomb"
        ];
        transition_duration = 1500;
        edge_smoothness = 0.05;
        transition_on_startup = false;
        default = {
          path = "/home/kiwi/Pictures/Wallpapers/wallhaven_6dvxww.jpg";
        };
      };

      shell = {
        corner_radius_scale = 1.0;
        font_family = "JetBrains Mono";
        time_format = "{:%H:%M}";
        date_format = "%A, %x";
        telemetry_enabled = false;
        clipboard_enabled = true;
        panel = {
          transparency_mode = "soft";
          borders = true;
          shadow = true;
          launcher_placement = "floating";
          launcher_position = "center";
        };
        launcher = {
          track_usage = true;
          sort_by_usage = true;
          pinned = [ "com.anthropic.Claude" ];
        };
      };

      bar = {
        main = {
          enabled = false;
          position = "bottom";
          font_family = "JetBrains Mono";
          thickness = 34;
          background_opacity = 0.93;
          radius = 12;
          margin_ends = 4;
          margin_edge = 4;
          padding = 4;
          widget_spacing = 10;
          font_scale = 1.21;
          shadow = true;
          reserve_space = true;
          capsule = true;
          start = [
            "clock"
            "sysmon"
            "media"
          ];
          center = [ ];
          end = [
            "tray"
            "notifications"
            "battery"
            "volume"
            "brightness"
            "control-center"
          ];
          monitor = {
            laptop = {
              match = "eDP-1";
              enabled = true;
            };
          };
        };
      };

      widget = {
        clock = {
          format = "{:%H:%M %a, %b %d}";
        };
        control-center = {
          custom_image = "/usr/share/icons/cachyos.svg";
          custom_image_colorize = false;
        };
      };
    };
    force = true;
  };
}
