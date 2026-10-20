{
  programs.alacritty = {
    enable = true;
    package = null;
    settings = {
      general = {
        live_config_reload = true;
      };

      window = {
        decorations = "None";
        padding = {
          x = 8;
          y = 8;
        };
      };

      font = {
        size = 13.0;
        normal = {
          family = "JetBrains Mono";
        };
      };

      cursor = {
        style = {
          shape = "Block";
          blinking = "Off";
        };
      };

      mouse = {
        hide_when_typing = true;
      };

      keyboard.bindings = [
        {
          key = "C";
          mods = "Control|Shift";
          action = "Copy";
        }
        {
          key = "V";
          mods = "Control|Shift";
          action = "Paste";
        }
        {
          key = "Insert";
          mods = "Shift";
          action = "Paste";
        }
      ];

      colors = {
        draw_bold_text_with_bright_colors = true;

        primary = {
          foreground = "#e0def4";
          background = "#191724";
        };

        cursor = {
          text = "#191724";
          cursor = "#e0def4";
        };

        selection = {
          text = "#e0def4";
          background = "#403d52";
        };

        normal = {
          black = "#26233a";
          red = "#eb6f92";
          green = "#31748f";
          yellow = "#f6c177";
          blue = "#9ccfd8";
          magenta = "#c4a7e7";
          cyan = "#ebbcba";
          white = "#e0def4";
        };

        bright = {
          black = "#6e6a86";
          red = "#eb6f92";
          green = "#31748f";
          yellow = "#f6c177";
          blue = "#9ccfd8";
          magenta = "#c4a7e7";
          cyan = "#ebbcba";
          white = "#e0def4";
        };
      };
    };
  };
}
