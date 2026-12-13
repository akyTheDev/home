-- Set leader
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Core
require('core.options')
require('core.keymaps')

-- Plugins
require('plugins')

require('plugins.modus')

require('plugins.fzf')
require('plugins.treesitter')
require('plugins.lsp')
require('plugins.blink')
require('plugins.oil')
require('plugins.harpoon')
require('plugins.pairs')
require('plugins.neogit')
require('plugins.gitsigns')
require('plugins.conform')
require('plugins.lazydev')
require('plugins.surround')
require('plugins.which-key')
require('plugins.iz')
