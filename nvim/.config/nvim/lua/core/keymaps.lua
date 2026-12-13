-- Formatter
vim.keymap.set('n', '<leader>f', function()
	require('conform').format({ async = true })
end, { desc = 'Format buffer' })

-- Show diagnostics
vim.keymap.set('n', '<leader>vd', vim.diagnostic.open_float, { desc = 'Show diagnostics' })
vim.keymap.set({ 'n', 'v' }, '<leader>vca', vim.lsp.buf.code_action, { desc = 'Code actions' })
vim.keymap.set("n", "<leader>vrr", vim.lsp.buf.references, { desc = "Find references" })
vim.keymap.set("n", "<leader>vrn", vim.lsp.buf.rename, { desc = "Rename" })


-- LSP
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })

-- Go
vim.keymap.set(
	"n",
	"<leader>goe",
	"oif err != nil {<CR>}<Esc>Oreturn err<Esc>",
	{ desc = 'Insert if err != nil' }
)
