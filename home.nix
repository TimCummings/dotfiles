{ config, inputs, pkgs, ... }:

{
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    actionlint
    direnv
    fd
    (if stdenv.isDarwin then ghostty-bin else ghostty)
    git
    inputs.crit.packages.${pkgs.stdenv.hostPlatform.system}.default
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
    LANG = "en_US.UTF-8";
    LESSHISTFILE = "-";
    NNN_TRASH = "2";
  } // (if pkgs.stdenv.isDarwin then {
      ANDROID_HOME = "${config.home.homeDirectory}/Library/Android/sdk";
  } else {});

  imports = [ ./neovim.nix ];

  nix = {
    package = pkgs.nix;
    settings.experimental-features = [
      "flakes"
      "nix-command"
    ];
  };

  programs.fzf = {
    defaultCommand = "fd --color=always";
    defaultOptions =
      let clipboard = if pkgs.stdenv.isDarwin then "pbcopy" else "wl-copy";
      in [
        "--ansi"
        "--border"
        "--color=bg+:#1e1c31"
        "--header 'CTRL-D: Directories | CTRL-F: Files | CTRL-H: Hidden'"
        "--height 40%"
        "--info=inline"
        "--layout=reverse"
        "--no-separator"
        "--prompt='All > '"
        "--bind 'ctrl-d:change-prompt(Directories > )+reload(fd --color=always --type d)'"
        "--bind 'ctrl-f:change-prompt(Files > )+reload(fd --color=always --type f)'"
        "--bind 'ctrl-h:change-prompt(Hidden > )+reload(fd --color=always --hidden)'"
        "--bind 'ctrl-y:execute-silent(echo {+} | ${clipboard})+abort'"
      ];
    enable = true;
    enableZshIntegration = true;
  };

  programs.home-manager.enable = true;

  programs.mise = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "github.com" = {
        IdentitiesOnly = true;
        User = "git";
      };

      "tjc" = {
        HostName = "timothyjcummings.com";
        IdentityFile = "~/.ssh/id_rsa";
        User = "tjc";
      };

      "*" = {
        AddKeysToAgent = "4h";
        ServerAliveInterval = 120;
      };
    };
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
    shellAliases = {
      g = "git";
      ga = "git add";
      gb = "git branch";
      gbc = "git branch | cat";
      gbf = "git checkout $(git branch | fzf)";
      gc = "git commit -v";
      gco = "git checkout";
      gcp = "git cherry-pick";
      gd = "git diff";
      gdc = "git diff --cached";
      gf = "git fetch";
      gfa = "git fetch --all";
      gl = "git log";
      gp = "git pull";
      gr = "git rebase";
      gri = "git rebase --interactive";
      gsh = "git show";
      gst = "git status";
      gsw = "git switch";
      gwt = "git worktree";
      lg = "lazygit";
      psf = "ps aux | fzf";
    };
  };

  home.file.".claude" = {
    recursive = true;
    source = ./config/claude;
  };
  home.file.".claude/skills".source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/agents/skills";
  home.file.".codex/skills".source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/agents/skills";
  home.file.".codex/AGENTS.md".source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/agents/personal.md";
  home.file.".vimrc".source = ./config/vim/vimrc;

  xdg.configFile."agents" = {
    recursive = true;
    source = ./config/agents;
  };
  xdg.configFile."crit/config.json".source = ./config/crit/config.json;
  xdg.configFile."ghostty" = {
    recursive = true;
    source = ./config/ghostty;
  };
  xdg.configFile."git/config".source = ./config/git/config;
  xdg.configFile."kitty".source = ./config/kitty;
  xdg.configFile."mise/config.toml".source = ./config/mise/config.toml;
  xdg.configFile."starship.toml".source = ./config/starship.toml;
}
