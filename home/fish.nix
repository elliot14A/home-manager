{
  config,
  pkgs,
  lib,
  ...
}:
{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set -g fish_greeting ""

      set -gx EDITOR nvim
      set -gx VISUAL nvim
      set -gx TERM xterm-256color

      fish_add_path $HOME/.local/bin
      fish_add_path $HOME/.cargo/bin
      fish_add_path $HOME/.pulumi/bin
      fish_add_path $HOME/.ghcup/bin
      fish_add_path "$HOME/.cache/.bun/bin"

      if type -q rocky
        rocky completion fish | source
      end

      if test -f "$XDG_RUNTIME_DIR/agenix/portkey_api_key"
        set -gx PORTKEY_API_KEY (cat "$XDG_RUNTIME_DIR/agenix/portkey_api_key" | string trim)
        set -gx ANTHROPIC_API_KEY $PORTKEY_API_KEY
      end
    '';

    shellAliases = {
      l = "eza -la";
      ll = "eza -l";
      ls = "eza";
      cat = "bat";
      ".." = "cd ..";
      "..." = "cd ../..";

      v = "nvim";
      vim = "nvim";

      z = "zellij";
      zj = "zellij";
      za = "z attach";

      lg = "lazygit";

      kiwi-kube = "kubectl --kubeconfig=$HOME/.pulumi/k3s/config";
      kiwi-k9s = "KUBECONFIG=$HOME/.pulumi/k3s/config k9s";

      cleanclip = "cliphist wipe && wl-copy --clear && wl-copy --primary --clear";

      hms = "home-manager switch --flake .#kiwi -b backup";
    };

    plugins = [
      {
        name = "autopair";
        src = pkgs.fishPlugins.autopair-fish.src;
      }
      {
        name = "fzf";
        src = pkgs.fishPlugins.fzf-fish.src;
      }
    ];

    functions = {
      znew = ''
        if test (count $argv) -eq 0
            echo "Error: session name required"
            echo "Usage: znew <session-name>"
            return 1
        end

        env -u ZELLIJ -u ZELLIJ_SESSION_NAME zellij -s "$argv[1]" -n dev
      '';

      fish_user_key_bindings = ''
        fish_vi_key_bindings
        bind -M default v edit_command_buffer
      '';

      agenix = ''
        if test -n "$DEPLOYER_IDENTITY"
            command agenix -i "$DEPLOYER_IDENTITY" $argv
        else
            command agenix $argv
        end
      '';
    };
  };
}
