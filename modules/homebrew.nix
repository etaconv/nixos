{
  homebrew = {
    enable = true;
    onActivation.cleanup = "uninstall";
    brews = [ "tag" ];

    casks = [
      "bettermouse"
      "claude"
      "deepseek-harness"
      "discord"
      "firefox"
      "ghostty"
      "google-chrome"
      "iina"
      "insomnia"
      "linearmouse"
      "obs"
      "obsidian"
      "openmtp"
      "orbstack"
      "prismlauncher"
      "raycast"
      "rectangle"
      "signal"
      "steam"
      "visual-studio-code"
      "zen"
      "zotero"
    ];

    extraConfig = ''
      cask "anki", args: { force: true }
      cask "calibre", args: { force: true }
      cask "capcut", args: { force: true }
      cask "keepassxc", args: { force: true }
      cask "monero-wallet", args: { force: true }
      cask "orcaslicer", args: { force: true }
      cask "quicklook-video", args: { force: true }
    '';
  };
}
