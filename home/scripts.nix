{
  home.file.".local/bin/clipwatch-images" = {
    executable = true;
    text = ''
      #!/usr/bin/env bash
      set -euo pipefail

      umask 077

      wl-paste --type image/png --watch sh -c '
        ts=$(date +%Y%m%d-%H%M%S)
        file="/tmp/clipboard-''${ts}.png"
        cat > "$file"
        ln -sf "$file" /tmp/clipboard-latest.png
      '
    '';
  };
}
