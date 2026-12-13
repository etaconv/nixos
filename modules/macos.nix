{
  system.defaults = {
    NSGlobalDomain = {
      ApplePressAndHoldEnabled = false;
      NSDocumentSaveNewDocumentsToCloud = false;
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
    };

    dock = {
      autohide = true;
      tilesize = 29;
      mru-spaces = false;
      wvous-br-corner = 4; # Quick Note
    };

    finder = {
      ShowStatusBar = true;
      FXPreferredViewStyle = "icnv"; # icons
    };

    WindowManager = {
      EnableTilingByEdgeDrag = false;
      EnableTilingOptionAccelerator = false;
    };
  };
}
