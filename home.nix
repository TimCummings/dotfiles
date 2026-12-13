{ pkgs, ... }:

{
  home.homeDirectory = "/home/tjc";
  home.stateVersion = "26.05";
  home.username = "tjc";

  xdg.configFile."ghostty" = {
    source = ./config/ghostty;
    recursive = true;
  };
  xdg.configFile."mise/config.toml".source = ./config/mise/config.toml;
  xdg.configFile."starship.toml".source = ./config/starship.toml;

  home.packages = [
    pkgs.actionlint
    pkgs.direnv
    pkgs.fd
    pkgs.fzf
    pkgs.ghostty
    pkgs.jq
    pkgs.k9s
    pkgs.lazygit
    pkgs.lua-language-server
    pkgs.mise
    pkgs.nnn
    pkgs.ripgrep
    pkgs.ruby-lsp
    pkgs.shellcheck
    pkgs.starship
    pkgs.yamllint
  ];

  imports = [ ./neovim.nix ];

  programs.home-manager.enable = true;

  programs.tmux = {
    enable = true;
    extraConfig = builtins.readFile ./config/tmux/tmux.conf;
    plugins = [ pkgs.tmuxPlugins.fingers ];
  };
}
