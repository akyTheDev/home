require('nvim-treesitter').install({
	'bash', 'css', 'dockerfile', 'go', 'gomod', 'gosum', 'html', 'javascript', 'json',
	'lua', 'markdown', 'markdown_inline', 'python', 'sql', 'toml', 'tsx', 'typescript',
	'vim', 'vimdoc', 'yaml',
})

-- Treesitter highlighting and indentation for every filetype that has a parser
vim.api.nvim_create_autocmd('FileType', {
	group = vim.api.nvim_create_augroup('my.treesitter', { clear = true }),
	callback = function(ev)
		if pcall(vim.treesitter.start, ev.buf) then
			vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})
