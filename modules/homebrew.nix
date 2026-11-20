{
  homebrew = {
    enable = true;
    onActivation.cleanup = "uninstall";
    brews = [ "tag"
              "steipete/tap/peekaboo"
    ];
    casks = [
      "ghostty"
      "emacs"
      "iina"
      "quarto"
    ];
  };
}
