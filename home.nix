{ config, pkgs, ... }:

{
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    actionlint
    direnv
    fd
    (if stdenv.isDarwin then ghostty-bin else ghostty)
    git
    jq
    k9s
    kitty
    lazygit
    lua-language-server
    nnn
    ripgrep
    ruby-lsp
    shellcheck
    starship
    yamllint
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

  home.file.".claude" = {
    recursive = true;
    source = ./config/claude;
  };
  home.file.".claude/skills".source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/agents/skills";
  home.file.".codex/skills".source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/agents/skills";
  home.file.".codex/AGENTS.md".source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/agents/personal.md";

  xdg.configFile."agents" = {
    recursive = true;
    source = ./config/agents;
  };
  xdg.configFile."ghostty" = {
    recursive = true;
    source = ./config/ghostty;
  };
  xdg.configFile."git/config".source = ./config/git/config;
  xdg.configFile."kitty".source = ./config/kitty;
  xdg.configFile."mise/config.toml".source = ./config/mise/config.toml;
  xdg.configFile."starship.toml".source = ./config/starship.toml;
}
