{ pkgs, ... }:
let
  opencode-wrapped = pkgs.symlinkJoin {
    name = "opencode";
    paths = [ pkgs.opencode ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/opencode \
        --run 'if [ -f "''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/agenix/portkey_api_key" ]; then export PORTKEY_API_KEY="$(cat "''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/agenix/portkey_api_key" | tr -d " \r\n")"; export ANTHROPIC_API_KEY="$PORTKEY_API_KEY"; fi'
    '';
  };
in
{
  home.packages = with pkgs; [
    wlsunset # blue light filter backend; Noctalia's NightLight launches `wlsunset` from PATH
    opencode-wrapped
    wget
    curl
    tree
    eza
    lazyssh
    nixfmt
    ffmpeg
    whois
    file
    rustup
    gcc
    nodejs
    bun
    python3
    jq
    ripgrep
    fd
    yazi
    wl-clipboard
    cliphist
    parted
    usbutils
    smartmontools
    pciutils
  ];
}
