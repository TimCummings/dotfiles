{
  description = "Tim's Nix Home Manager configuration.";

  inputs = {
    buffer-manager-nvim = {
      url = "github:j-morano/buffer_manager.nvim";
      flake = false;
    };

    crit.url = "github:tomasz-tomczyk/crit/v0.25.1";

    home-manager = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/home-manager/release-26.05";
    };

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-neovim.url = "github:NixOS/nixpkgs/nixos-unstable";

    nnn-nvim = {
      url = "github:luukvbaal/nnn.nvim";
      flake = false;
    };
  };

  outputs = inputs@{ home-manager, nixpkgs, ... }: {
    # Linux
    homeConfigurations.tjc = home-manager.lib.homeManagerConfiguration {
      extraSpecialArgs = { inherit inputs; };
      modules = [
        ./home.nix
        {
          home.homeDirectory = "/home/tjc";
          home.username = "tjc";

          programs.ssh.settings."github.com".IdentityFile = "~/.ssh/id_rsa_personal";

          services.ssh-agent.enable = true;

          targets.genericLinux.gpu.enable = true;

          xdg.configFile."brave-flags.conf".text = ''
            --enable-features=MiddleClickAutoscroll
          '';
          xdg.configFile."hypr" = {
            source = ./config/hypr;
            recursive = true;
          };
          xdg.configFile."noctalia" = {
            source = ./config/noctalia;
            recursive = true;
          };
        }
      ];
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    };

    # MacOS
    homeConfigurations."timothycummings@Chriss-MacBook-Pro.local" = home-manager.lib.homeManagerConfiguration {
      extraSpecialArgs = { inherit inputs; };
      modules = [
        ./home.nix
        {
          home.homeDirectory = "/Users/timothycummings";
          home.username = "timothycummings";

          programs.aerospace.enable = true;
          programs.ssh.settings = {
            "github.com" = {
              IdentityFile = "~/.ssh/id_ed25519_work";
              UseKeychain = true;
            };
          };

          xdg.configFile."aerospace".source = ./config/aerospace;
          xdg.configFile."rex" = {
            recursive = true;
            source = ./config/rex;
          };
        }
      ];
      pkgs = nixpkgs.legacyPackages.aarch64-darwin;
    };
  };
}
