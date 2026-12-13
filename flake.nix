{
  description = "eta's macOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    llm-agents.url = "github:numtide/llm-agents.nix";
    llm-agents.inputs.nixpkgs.follows = "nixpkgs";
    whichspace.url = "github:etaconv/WhichSpace-NoAnim";
    whichspace.inputs.nixpkgs.follows = "nixpkgs";
    shhhcreen.url = "github:etaconv/shhhscreen";
    shhhcreen.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nix-darwin,
      llm-agents,
      nixpkgs-stable,
      whichspace,
      shhhcreen,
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
            environment.systemPackages = [
              whichspace.packages.${system}.default
              shhhcreen.packages.${system}.default
            ];
          }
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
