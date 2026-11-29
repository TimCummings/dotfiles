local M = {}

function M.setup()
  require('buffer_manager').setup({
    height = 0.5,
    select_menu_item_commands = {
      c = { key = '<C-c>', command = 'bd' },
      t = { key = '<C-t>', command = 'tabe' },
      v = { key = '<C-x>', command = 'split' },
      h = { key = '<C-v>', command = 'vsplit' },
    },
    width = 0.8,
  })

  require('colorizer').setup({
    user_default_options = {
      mode = 'virtualtext',
      names = false,
      virtualtext_inline = true,
    },
  })

  local cmp = require('cmp')
  local luasnip = require('luasnip')

  cmp.setup({
    snippet = {
      expand = function(args)
        luasnip.lsp_expand(args.body)
      end,
    },
    mapping = {
      ['<C-p>'] = cmp.mapping.select_prev_item(),
      ['<C-n>'] = cmp.mapping.select_next_item(),
      ['<C-d>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.close(),
      ['<Tab>'] = function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        elseif luasnip.expand_or_jumpable() then
          luasnip.expand_or_jump()
        else
          fallback()
        end
      end,
      ['<S-Tab>'] = function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        elseif luasnip.jumpable(-1) then
          luasnip.jump(-1)
        else
          fallback()
        end
      end,
    },
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
      { name = 'luasnip' },
    }, {
      { name = 'buffer' },
      { name = 'nvim_lua' },
    }),
    window = {
      documentation = cmp.config.window.bordered({
        border = 'none',
        side_padding = 4,
        winhighlight = 'Normal:Pmenu,FloatBorder:FloatBorder,CursorLine:CursorLine,Search:None',
      }),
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

  local nnn = require('nnn')
  local builtin = nnn.builtin
  nnn.setup({
    auto_close = false,
    auto_open = {
      empty = true,
      setup = nil,
      tabpage = nil,
    },
    explorer = {
      cmd = 'nnn -oR',
      fullscreen = false,
    },
    mappings = {
      { '<C-t>', builtin.open_in_tab },       -- open file(s) in tab
      { '<C-x>', builtin.open_in_split },     -- open file(s) in split
      { '<C-v>', builtin.open_in_vsplit },    -- open file(s) in vertical split
      -- { '<C-p>', builtin.open_in_preview },   -- open file in preview split keeping nnn focused
      { '<C-y>', builtin.copy_to_clipboard }, -- copy file(s) to clipboard
      -- { '<C-w>', builtin.cd_to_path },        -- cd to file directory
      -- { '<C-e>', builtin.populate_cmdline },  -- populate cmdline (:) with file(s)
    },
    quitcd = 'cd',
    picker = {
      cmd = 'nnn -oR',
      fullscreen = false,
    },
    replace_netrw = 'picker',
  })

  require('notify').setup({
    background_colour = '#2e3440',
    stages = 'slide',
  })

  local treesitter_filetypes = {
    'bash',
    'css',
    'dockerfile',
    'elixir',
    'go',
    'graphql',
    'help',
    'html',
    'javascript',
    'json',
    'lua',
    'markdown',
    'nix',
    'ruby',
    'rust',
    'scss',
    'typescript',
    'vim',
    'yaml',
  }
  vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('treesitter-highlighting', { clear = true }),
    pattern = treesitter_filetypes,
    callback = function(args)
      vim.treesitter.start(args.buf)
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
  })

  require('plugins.statusline').setup()

  require('render-markdown').setup({
    bullet = {
      highlight = 'FloatBorder',
      icons = { '•', '-', '∘' },
    },
    code = {
      conceal_delimiters = false,
      highlight_language = 'Comment',
    },
    dash = {
      highlight = 'FloatBorder',
    },
    heading = {
      border = false,
      icons = { '◆ ', '◇ ', '● ', '◯ ', '▶ ', '▷ ' },
      right_pad = 2,
      width = { 'full', 'full', 'block' },
    },
    pipe_table = {
      head = 'FloatBorder',
      row = 'FloatBorder',
    },
    sign = { enabled = false },
  })

  local telescope = require('telescope')
  telescope.setup({
    defaults = {
      layout_config = {
        horizontal = { prompt_position = 'top' },
      },
      sorting_strategy = 'ascending',
    },
  })
  telescope.load_extension('fzf')
  telescope.load_extension('notify')

  require('trouble').setup({ auto_close = true })

  require('tokyonight').setup({ styles = { floats = 'normal' } })
  vim.cmd.colorscheme('tokyonight')

  local wk = require('which-key')
  wk.setup()
  local on_attach = function(_, bufnr)
    wk.add({
      { '<C-k>', vim.lsp.buf.signature_help, buffer = bufnr, mode = 'i', desc = 'signature help' },
      { '<Leader>ca', vim.lsp.buf.code_action, buffer = bufnr, desc = 'LSP code actions' },
      { '<Leader>rn', vim.lsp.buf.rename, buffer = bufnr, desc = 'LSP rename' },
      { 'gd', vim.lsp.buf.definition, buffer = bufnr, desc = 'go to definition' },
      { 'gD', vim.lsp.buf.declaration, buffer = bufnr, desc = 'go to declaration' },
      { 'gi', vim.lsp.buf.implementation, buffer = bufnr, desc = 'implementations' },
      { 'gr', '<cmd>Trouble lsp toggle<cr>', buffer = bufnr, desc = 'references' },
      { 'K', vim.lsp.buf.hover, buffer = bufnr, desc = 'hover' },
    })
  end

  local capabilities = vim.lsp.protocol.make_client_capabilities()
  capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

  local open_floating_preview = vim.lsp.util.open_floating_preview
  function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
    opts = opts or {}
    opts.border = 'rounded'
    return open_floating_preview(contents, syntax, opts, ...)
  end

  vim.lsp.config('*', {
    capabilities = capabilities,
    on_attach = on_attach,
  })

  vim.lsp.config('lua_ls', {
    settings = {
      Lua = {
        diagnostics = { globals = { 'vim' } },
      },
    },
  })

  vim.lsp.config('ruby_lsp', {
    init_options = {
      addonSettings = {
        ['Ruby LSP Rails'] = {
          enablePendingMigrationsPrompt = false,
        },
      },
    },
  })

  vim.lsp.enable({ 'lua_ls', 'ruby_lsp' })
  vim.o.completeopt = 'menu,menuone,noselect'
end

return M
