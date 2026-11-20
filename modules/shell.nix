{ pkgs, ... }:
{
  programs.zsh.enable = true;
  environment.shells = [ pkgs.zsh ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
