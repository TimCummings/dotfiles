{
  description = "Tim's Nix Home Manager configuration.";

  inputs = {
    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager/release-26.05";
    };

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs = { home-manager, nixpkgs, ... }: {
    homeConfigurations."tjc@cc-cachyos" = home-manager.lib.homeManagerConfiguration {
      modules = [ ./home.nix ];
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    };
  };
}
