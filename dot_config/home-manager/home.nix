{ pkgs, ... }:

{
  home.homeDirectory = "/home/tjc";
  home.stateVersion = "26.05";
  home.username = "tjc";

  programs.fd.enable = true;

  programs.home-manager.enable = true;

  programs.neovim = {
    enable = true;
    sideloadInitLua = true;

    plugins = with pkgs.vimPlugins; [
      gitsigns-nvim
      goyo-vim
      heirline-nvim
      incline-nvim
      limelight-vim
      mini-bracketed
      nvim-colorizer-lua
      nvim-notify
      (nvim-treesitter.withPlugins (p: with p; [
        bash
        css
        dockerfile
        elixir
        go
        graphql
        html
        javascript
        json
        lua
        markdown
        markdown_inline
        nix
        ruby
        rust
        scss
        typescript
        vim
        vimdoc
        yaml
      ]))
      nvim-web-devicons
      plenary-nvim
      render-markdown-nvim
      telescope-nvim
      telescope-fzf-native-nvim
      tokyonight-nvim
      trouble-nvim
      vim-repeat
      vim-surround
      vim-table-mode
      which-key-nvim
    ];
  };

  programs.ripgrep.enable = true;
}
