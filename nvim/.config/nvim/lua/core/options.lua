-- Relative line numbers
vim.o.relativenumber = true
vim.o.nu = true

-- Global indentation defaults (spaces, 4-wide)
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true

-- Per-language indentation overrides
vim.api.nvim_create_autocmd('FileType', {
	group = vim.api.nvim_create_augroup('my.indent', { clear = true }),
	callback = function(ev)
		local ft = ev.match
		if ft == 'go' then
			-- gofmt requires real tabs; display them at width 4
			vim.bo.expandtab = false
			vim.bo.tabstop = 4
			vim.bo.shiftwidth = 4
			vim.bo.softtabstop = 4
		elseif ft == 'javascript' or ft == 'javascriptreact'
		    or ft == 'typescript' or ft == 'typescriptreact' then
			vim.bo.expandtab = true
			vim.bo.tabstop = 2
			vim.bo.shiftwidth = 2
			vim.bo.softtabstop = 2
		end
	end,
})

-- Case insensitive searching
vim.o.ignorecase = true
vim.o.smartcase = true

-- Sync clipboard
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

-- Raise dialog if unsaved buffer
vim.o.confirm = true

-- Time to finish a mapping like <leader>vca
vim.o.timeoutlen = 1500

-- Rounded borders on all floating windows (hover, diagnostics, ...)
vim.o.winborder = 'rounded'

-- Sign column always visible
vim.o.signcolumn = 'yes'

-- Vim diagnostics
vim.diagnostic.config({
	severity_sort = true,
	update_in_insert = false,
	virtual_text = {
		spacing = 4,
		source = 'if_many',
		prefix = '●',
	},
	float = {
		border = 'rounded',
		source = 'if_many',
	},
	jump = { float = true },
})

-- Highlight yanks
vim.api.nvim_create_autocmd('TextYankPost', {
	group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
	callback = function() vim.hl.on_yank() end
})
