{ pkgs, ... }:
let
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
in
{
  programs.kitty = {
    enable = true;
    package = null;

    font = {
      name = "JetBrains Mono";
      size = 13;
    };

    settings = {
      window_padding_width = 8;
      hide_window_decorations = if isLinux then "yes" else "titlebar-only";

      cursor_shape = "block";
      cursor_blink_interval = 0;

      mouse_hide_wait = -1;

      foreground = "#e0def4";
      background = "#191724";

      cursor = "#e0def4";
      cursor_text_color = "#191724";

      selection_foreground = "#e0def4";
      selection_background = "#403d52";

      color0 = "#26233a";
      color1 = "#eb6f92";
      color2 = "#31748f";
      color3 = "#f6c177";
      color4 = "#9ccfd8";
      color5 = "#c4a7e7";
      color6 = "#ebbcba";
      color7 = "#e0def4";

      color8 = "#6e6a86";
      color9 = "#eb6f92";
      color10 = "#31748f";
      color11 = "#f6c177";
      color12 = "#9ccfd8";
      color13 = "#c4a7e7";
      color14 = "#ebbcba";
      color15 = "#e0def4";
    }
    // (if isLinux then { } else { macos_option_as_alt = "both"; });

    keybindings =
      if isLinux then
        {
          "ctrl+shift+c" = "copy_to_clipboard";
          "ctrl+shift+v" = "paste_from_clipboard";
          "shift+insert" = "paste_from_clipboard";
        }
      else
        {
          "cmd+c" = "copy_to_clipboard";
          "cmd+v" = "paste_from_clipboard";
        };
  };
}
