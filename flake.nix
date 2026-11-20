{
  description = "eta's macOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    llm-agents.url = "github:numtide/llm-agents.nix";
    llm-agents.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nix-darwin,
      llm-agents,
      nixpkgs-stable,
      ...
    }:
    let
      system = "aarch64-darwin";
      pkgs = self.darwinConfigurations.mbp.pkgs;
      pkgs-stable = import nixpkgs-stable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      darwinConfigurations.mbp = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit self pkgs-stable; };
        modules = [
          ./configuration.nix
          {
            nixpkgs = {
              hostPlatform = system;
              config.allowUnfree = true;
              overlays = [ llm-agents.overlays.shared-nixpkgs ];
            };
          }
        ];
      };

      formatter.${system} = pkgs.nixfmt;
      checks.${system}.darwin = self.darwinConfigurations.mbp.system;
    };
}
