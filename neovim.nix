{ inputs, pkgs, ... }:

let
  bufferManagerNvim = pkgs.vimUtils.buildVimPlugin {
    dependencies = [ pkgs.vimPlugins.plenary-nvim ];
    pname = "buffer-manager.nvim";
    src = inputs.buffer-manager-nvim;
    version = inputs.buffer-manager-nvim.shortRev;
  };

  nnnNvim = pkgs.vimUtils.buildVimPlugin {
    pname = "nnn.nvim";
    src = inputs.nnn-nvim;
    version = inputs.nnn-nvim.shortRev;
  };
in
{
  xdg.configFile."nvim/after".source = ./config/nvim/after;
  xdg.configFile."nvim/lua".source = ./config/nvim/lua;

  programs.neovim = {
    enable = true;
    initLua = builtins.readFile ./config/nvim/init.lua;

    plugins = with pkgs.vimPlugins; [
      bufferManagerNvim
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
}
