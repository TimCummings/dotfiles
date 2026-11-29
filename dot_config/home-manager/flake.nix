{
  description = "Tim's Nix Home Manager configuration.";

  inputs = {
    buffer-manager-nvim = {
      url = "github:j-morano/buffer_manager.nvim/a39ab3851a5487ac39cac4be43715b69349b8df7";
      flake = false;
    };

    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager/release-26.05";
    };

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    nnn-nvim = {
      url = "github:luukvbaal/nnn.nvim/efe690293eee87558f034a83ed96157e52639cdb";
      flake = false;
    };
  };

  outputs = inputs@{ home-manager, nixpkgs, ... }: {
    homeConfigurations."tjc@cc-cachyos" = home-manager.lib.homeManagerConfiguration {
      extraSpecialArgs = { inherit inputs; };
      modules = [ ./home.nix ];
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    };
  };
}
