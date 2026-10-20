{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "JetBrains Mono:size=11";
        prompt = "\"clipboard> \"";
        terminal = "alacritty -e";
        lines = 15;
        width = 45;
        horizontal-pad = 20;
        vertical-pad = 15;
        inner-pad = 8;
      };

      colors = {
        background = "191724fa";
        text = "e0def4ff";
        prompt = "908caaff";
        placeholder = "6e6a86ff";
        input = "e0def4ff";
        match = "ebbcbaff";
        selection = "26233aff";
        selection-text = "e0def4ff";
        selection-match = "ebbcbaff";
        border = "ebbcbaff";
      };

      border = {
        width = 2;
        radius = 12;
        selection-radius = 8;
      };
    };
  };
}
