{ pkgs, pkgs-stable, ... }:
{
  environment.systemPackages = with pkgs; [
    fastfetch
    ffmpeg
    imagemagick
    wget
    yt-dlp
    vesktop

    zellij
    openssh
    ripgrep
    yq
    nodejs
    git
    neovim 
    gh

    nixd
    nixfmt
    statix
    deadnix
    nix-output-monitor
    shellcheck
    shfmt

    python3
    uv
    pyright

    deno
    typescript-language-server

    llm-agents.claude-code
    llm-agents.pi

    pkgs-stable.sioyek

    xh
  ];
}
