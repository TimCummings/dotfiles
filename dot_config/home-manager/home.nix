{ pkgs, ... }:

{
  home.homeDirectory = "/home/tjc";
  home.stateVersion = "26.05";
  home.username = "tjc";

  home.packages = [
    pkgs.lua-language-server
    pkgs.nnn
    pkgs.ruby-lsp
  ];

  imports = [ ./neovim.nix ];

  programs.fd.enable = true;
  programs.home-manager.enable = true;
  programs.ripgrep.enable = true;
}
