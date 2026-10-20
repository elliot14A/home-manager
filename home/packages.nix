{ pkgs, ... }:
{
  home.packages = with pkgs; [
    wlsunset # blue light filter backend; Noctalia's NightLight launches `wlsunset` from PATH
    opencode
    wget
    curl
    tree
    eza
    fastfetch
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
