{ pkgs, ... }:
{
  home.packages = with pkgs; [
    wlsunset # blue light filter backend; Noctalia's NightLight launches `wlsunset` from PATH
    opencode
    wget
    git
    curl
    tree
    eza
    fastfetch
    starship
    lazyssh
    lazygit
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
    bat
    fzf
    yazi
    wl-clipboard
    cliphist
    fuzzel
    parted
    usbutils
    smartmontools
    pciutils
  ];
}
