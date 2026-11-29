{ pkgs, ... }:

{
  home.homeDirectory = "/home/tjc";
  home.stateVersion = "26.05";
  home.username = "tjc";

  programs.fd.enable = true;

  programs.home-manager.enable = true;

  home.packages = [
    pkgs.lua-language-server
    pkgs.ruby-lsp
  ];

  programs.neovim = {
    enable = true;
    sideloadInitLua = true;

    plugins = with pkgs.vimPlugins; [
      cmp-cmdline
      cmp-buffer
      cmp-nvim-lsp
      cmp-nvim-lua
      cmp-path
      gitsigns-nvim
      goyo-vim
      heirline-nvim
      incline-nvim
      limelight-vim
      luasnip
      mini-bracketed
      nvim-colorizer-lua
      nvim-cmp
      nvim-lspconfig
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
