local ignore_globs =
"--glob=!node_modules --glob=!__pycache__ --glob=!.venv --glob=!venv --glob=!.pytest_cache --glob=!dist --glob=!build --glob=!target"

require("fzf-lua").setup({
	grep = {
		rg_opts = "--column --line-number --no-heading --color=always --smart-case --max-columns=4096 " ..
		    ignore_globs .. " -e",
	},
	keymap = {
		builtin = {
			["<C-d>"] = 'preview-page-down',
			["<C-u>"] = 'preview-page-up',
		},
	},
})

vim.keymap.set('n', '<leader><leader>', '<cmd>FzfLua files<cr>', { desc = 'Find files' })
vim.keymap.set('n', '<leader>/', '<cmd>FzfLua live_grep<cr>', { desc = 'Find live grep' })
