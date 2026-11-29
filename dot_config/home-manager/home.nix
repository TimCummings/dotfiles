{ inputs, pkgs, ... }:

let
  bufferManagerNvim = pkgs.vimUtils.buildVimPlugin {
    dependencies = [ pkgs.vimPlugins.plenary-nvim ];
    pname = "buffer-manager.nvim";
    src = inputs.buffer-manager-nvim;
    version = "a39ab3851a5487ac39cac4be43715b69349b8df7";
  };

  nnnNvim = pkgs.vimUtils.buildVimPlugin {
    pname = "nnn.nvim";
    src = inputs.nnn-nvim;
    version = "efe690293eee87558f034a83ed96157e52639cdb";
  };
in
{
  home.homeDirectory = "/home/tjc";
  home.stateVersion = "26.05";
  home.username = "tjc";

  programs.fd.enable = true;

  programs.home-manager.enable = true;

  home.packages = [
    pkgs.lua-language-server
    pkgs.nnn
    pkgs.ruby-lsp
  ];

  programs.neovim = {
    enable = true;
    sideloadInitLua = true;

    plugins = with pkgs.vimPlugins; [
      bufferManagerNvim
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
      nnnNvim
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
