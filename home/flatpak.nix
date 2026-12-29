{
  inputs,
  ...
}:

{
  imports = [
    inputs.flatpaks.homeModules.default
  ];

  services.flatpak = {
    enable = true;
    runWithoutGui = false;
    remotes = {
      "flathub" = "https://dl.flathub.org/repo/flathub.flatpakrepo";
    };
    packages = [
      "flathub:app/app.zen_browser.zen//stable"
      "flathub:app/com.google.Chrome//stable"
      "flathub:app/md.obsidian.Obsidian//stable"
      "flathub:app/com.obsproject.Studio//stable"
      "flathub:app/org.videolan.VLC//stable"
      "flathub:app/org.localsend.localsend_app//stable"
      "flathub:app/com.valvesoftware.Steam//stable"
      "flathub:app/org.mozilla.Thunderbird//stable"
    ];
  };
}
