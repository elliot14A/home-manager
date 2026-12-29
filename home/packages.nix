{
  config,
  pkgs,
  lib,
  ...
}:
let
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
  portkeySecretPath =
    if isLinux then
      "\${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/agenix/portkey_api_key"
    else
      config.age.secrets.portkey_api_key.path;
  opencode-wrapped = pkgs.symlinkJoin {
    name = "opencode";
    paths = [ pkgs.opencode ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/opencode \
        --run 'if [ -f "${portkeySecretPath}" ]; then export PORTKEY_API_KEY="$(cat "${portkeySecretPath}" | tr -d " \r\n")"; export ANTHROPIC_API_KEY="$PORTKEY_API_KEY"; fi'
    '';
  };
in
{
  home.packages =
    with pkgs;
    [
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
      nodejs
      bun
      python3
      jq
      ripgrep
      fd
      yazi
    ]
    ++ lib.optionals isLinux [
      gcc
      wlsunset # blue light filter backend; Noctalia's NightLight launches `wlsunset` from PATH
      wl-clipboard
      cliphist
      parted
      usbutils
      smartmontools
      pciutils
    ];
}
