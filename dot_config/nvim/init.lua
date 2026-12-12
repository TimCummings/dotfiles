-- nvim-tree recommends disabling netrw ASAP to avoid race conditions
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_netrwSettings = 1
vim.g.loaded_netrwFileHandlers = 1

require('settings')
require('highlights')
require('keymaps')
require('plugins').setup()
