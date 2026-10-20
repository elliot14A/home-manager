{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      "$schema" = "https://starship.rs/config-schema.json";
      add_newline = true;
      command_timeout = 1000;

      format = "$directory$git_branch$git_status$git_state$c$cpp$rust$golang$nodejs$python$java$lua$zig$nix_shell$direnv$package$docker_context$cmd_duration$line_break$character";

      palette = "rose-pine";

      palettes.rose-pine = {
        overlay = "#26233a";
        love = "#eb6f92";
        gold = "#f6c177";
        rose = "#ebbcba";
        pine = "#31748f";
        foam = "#9ccfd8";
        iris = "#c4a7e7";
        text = "#e0def4";
        subtle = "#908caa";
      };

      directory = {
        style = "rose";
        truncation_length = 3;
        truncation_symbol = "…/";
        read_only = " 󰌾";
        read_only_style = "love";
        home_symbol = "~";
        substitutions = {
          Documents = "Doc";
          Downloads = "Dl";
          Music = "Mus";
          Pictures = "Pic";
        };
      };

      git_branch = {
        style = "iris";
        symbol = " ";
        format = "on [$symbol$branch]($style) ";
      };

      git_status = {
        style = "love";
        format = "([$all_status$ahead_behind]($style) )";
        conflicted = "󰞇 ";
        ahead = "⇡$count ";
        behind = "⇣$count ";
        diverged = "⇡$ahead_count⇣$behind_count ";
        untracked = "?$count ";
        stashed = "≡ ";
        modified = "!$count ";
        staged = "+$count ";
        renamed = "»$count ";
        deleted = "✘$count ";
      };

      git_state = {
        style = "subtle";
        format = "\\([$state( $progress_current/$progress_total)]($style)\\) ";
      };

      character = {
        success_symbol = "[➜](bold rose)";
        error_symbol = "[➜](bold love)";
        vimcmd_symbol = "[❮](bold foam)";
        vimcmd_replace_one_symbol = "[❮](bold gold)";
        vimcmd_replace_symbol = "[❮](bold gold)";
        vimcmd_visual_symbol = "[❮](bold iris)";
      };

      cmd_duration = {
        min_time = 2000;
        style = "subtle";
        format = "took [$duration]($style) ";
      };

      nix_shell = {
        symbol = " ";
        style = "foam";
        format = "via [$symbol$state( \\($name\\))]($style) ";
      };

      direnv = {
        disabled = false;
        symbol = " ";
        style = "gold";
        format = "[$symbol$loaded]($style) ";
      };

      c = {
        symbol = " ";
        style = "foam";
        format = "via [$symbol($version(-$name))]($style) ";
      };

      cpp = {
        symbol = " ";
        style = "foam";
        format = "via [$symbol($version(-$name))]($style) ";
      };

      rust = {
        symbol = "󱘗 ";
        style = "rose";
        format = "via [$symbol($version)]($style) ";
      };

      golang = {
        symbol = " ";
        style = "foam";
        format = "via [$symbol($version)]($style) ";
      };

      nodejs = {
        symbol = " ";
        style = "gold";
        format = "via [$symbol($version)]($style) ";
      };

      python = {
        symbol = " ";
        style = "gold";
        format = "via [$symbol$pyenv_prefix($version)(\\($virtualenv\\))]($style) ";
      };

      java = {
        symbol = " ";
        style = "rose";
        format = "via [$symbol($version)]($style) ";
      };

      lua = {
        symbol = " ";
        style = "foam";
        format = "via [$symbol($version)]($style) ";
      };

      zig = {
        symbol = " ";
        style = "gold";
        format = "via [$symbol($version)]($style) ";
      };

      package = {
        symbol = "󰏗 ";
        style = "subtle";
        format = "is [$symbol$version]($style) ";
      };

      docker_context = {
        symbol = " ";
        style = "foam";
        format = "via [$symbol$context]($style) ";
      };
    };
  };
}
