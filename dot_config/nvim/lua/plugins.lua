local M = {}

function M.setup()
  require('colorizer').setup({
    user_default_options = {
      mode = 'virtualtext',
      names = false,
      virtualtext_inline = true,
    },
  })

  require('incline').setup({
    highlight = {
      groups = {
        InclineNormal = {
          default = true,
          group = 'StatusLine',
        },
        InclineNormalNC = {
          default = true,
          group = 'StatusLineNC',
        },
      },
    },

    window = {
      margin = {
        horizontal = 1,
        vertical = 0,
      },
    },
  })

  require('mini.bracketed').setup()

  require('notify').setup({
    background_colour = '#2e3440',
    stages = 'slide',
  })

  require('nvim-treesitter.configs').setup({
    highlight = { enable = true },
    incremental_selection = {
      enable = true,
      keymaps = {
        init_selection = '<A-o>',
        node_decremental = '<A-i>',
        node_incremental = '<A-o>',
        scope_incremental = '<A-O>',
      },
    },
    indent = {
      enable = true,
    }
  })

  require('trouble').setup({ auto_close = true })

  require('tokyonight').setup({ styles = { floats = 'normal' } })
  vim.cmd.colorscheme('tokyonight')

  require('which-key').setup()
end

return M
