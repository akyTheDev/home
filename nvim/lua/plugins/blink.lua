require('blink.cmp').setup({
	keymap = {
		preset = 'default',
		['<CR>'] = { 'accept', 'fallback' },
		-- Tab: önce Copilot önerisi, sonra snippet atlama, sonra normal tab
		['<Tab>'] = {
			function()
				if require('copilot.suggestion').is_visible() then
					require('copilot.suggestion').accept()
					return true
				end
			end,
			'snippet_forward',
			'fallback',
		},
	},

	completion = {
		menu = { border = 'rounded' },
		documentation = { auto_show = true, window = { border = 'rounded' } },
	},

	sources = {
		default = { 'lsp', 'path', 'snippets', 'buffer' },
	},
})
