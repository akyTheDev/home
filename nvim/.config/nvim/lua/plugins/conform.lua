local prettier = { 'prettier' }

require('conform').setup({
	formatters_by_ft = {
		javascript = prettier,
		javascriptreact = prettier,
		typescript = prettier,
		typescriptreact = prettier,
		json = prettier,
		yaml = prettier,
		markdown = prettier,
		css = prettier,
		html = prettier,
	},
	-- Go, Python and the rest are formatted by their LSP (gopls, ruff)
	default_format_opts = { lsp_format = 'fallback' },
	format_on_save = { timeout_ms = 2000 },
	formatters = {
		-- Only run prettier in projects that have a prettier config
		prettier = { require_cwd = true },
	},
})
