{ self, ... }:
{
  imports = [
    ./modules/homebrew.nix
    ./modules/macos.nix
    ./modules/networking.nix
    ./modules/security.nix
    ./modules/shell.nix
    ./modules/packages.nix
  ];

  nix.enable = false; # determinate

  system = {
    primaryUser = "eta";
    configurationRevision = self.rev or self.dirtyRev or null;
    stateVersion = 6;
  };
}
