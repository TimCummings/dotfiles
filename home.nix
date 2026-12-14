{ config, pkgs, ... }:

{
  home.stateVersion = "26.05";

  xdg.configFile."ghostty" = {
    source = ./config/ghostty;
    recursive = true;
  };
  xdg.configFile."git/config".source = ./config/git/config;
  xdg.configFile."mise/config.toml".source = ./config/mise/config.toml;
  xdg.configFile."starship.toml".source = ./config/starship.toml;

  home.packages = [
    pkgs.actionlint
    pkgs.direnv
    pkgs.fd
    (if pkgs.stdenv.isDarwin then pkgs.ghostty-bin else pkgs.ghostty)
    pkgs.git
    pkgs.jq
    pkgs.k9s
    pkgs.lazygit
    pkgs.lua-language-server
    pkgs.nnn
    pkgs.ripgrep
    pkgs.ruby-lsp
    pkgs.shellcheck
    pkgs.starship
    pkgs.yamllint
  ];

  home.sessionVariables = {
    BUNDLE_USER_CACHE = "${config.xdg.cacheHome}/bundle";
    BUNDLE_USER_CONFIG = "${config.xdg.configHome}/bundle";
    BUNDLE_USER_PLUGIN = "${config.xdg.dataHome}/bundle";
    EDITOR = "nvim";
    FZF_DEFAULT_COMMAND = "fd --color=always";
    FZF_DEFAULT_OPTS =
      let
        data = builtins.fromTOML (builtins.readFile ./.chezmoidata.toml);
      in
        if pkgs.stdenv.isDarwin then
        data.env.macos.FZF_DEFAULT_OPTS
      else
        data.env.linux.FZF_DEFAULT_OPTS;
    LANG = "en_US.UTF-8";
    LESSHISTFILE = "-";
    NNN_TRASH = "2";
  } // (if pkgs.stdenv.isDarwin then {
      ANDROID_HOME = "${config.home.homeDirectory}/Library/Android/sdk";
  } else {});

  imports = [ ./neovim.nix ];

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.home-manager.enable = true;

  programs.mise = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.tmux = {
    enable = true;
    extraConfig = builtins.readFile ./config/tmux/tmux.conf;
    plugins = [ pkgs.tmuxPlugins.fingers ];
  };

  programs.zsh = {
    dotDir = config.home.homeDirectory;
    enable = true;
    envExtra = ''
      export XDG_CACHE_HOME="''${XDG_CACHE_HOME:-$HOME/.cache}"
      export XDG_CONFIG_HOME="''${XDG_CONFIG_HOME:-$HOME/.config}"
      export XDG_DATA_HOME="''${XDG_DATA_HOME:-$HOME/.local/share}"

      typeset -U path
      path=("$HOME/.local/bin" $path)
    '';
    initContent = builtins.readFile ./config/zsh/zshrc;
    shellAliases = (builtins.fromTOML (builtins.readFile ./.chezmoidata.toml)).abbreviations;
  };
}
