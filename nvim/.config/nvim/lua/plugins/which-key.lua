require('mini.icons').setup()

local wk = require('which-key')

wk.setup({
	preset = 'modern',
	win = {
		border = 'rounded',
		padding = { 1, 2 },
		title = ' Keys ',
		title_pos = 'center',
	},
	layout = { spacing = 4 },
	icons = { group = '', separator = '›' },
})

-- Group names and icons; each mapping's own desc fills in the rest
wk.add({
	{ '<leader><leader>', icon = { icon = '', color = 'green' } },
	{ '<leader>/', icon = { icon = '󱎸', color = 'green' } },
	{ '<leader>e', icon = { icon = '', color = 'yellow' } },
	{ '<leader>f', icon = { icon = '󰉢', color = 'azure' } },
	{ '<leader>a', icon = { icon = '󰛢', color = 'red' } },
	{ '<leader>A', icon = { icon = '󰛢', color = 'red' } },
	{ '<leader>1', icon = { icon = '󰛢', color = 'red' } },
	{ '<leader>2', icon = { icon = '󰛢', color = 'red' } },
	{ '<leader>3', icon = { icon = '󰛢', color = 'red' } },
	{ '<leader>4', icon = { icon = '󰛢', color = 'red' } },

	{ '<leader>g', group = 'Git', icon = { icon = '󰊢', color = 'orange' } },
	{ '<leader>go', group = 'Go', icon = { icon = '', color = 'cyan' } },
	{ '<leader>v', group = 'LSP', icon = { icon = '', color = 'blue' } },
	{ '<leader>vr', group = 'References / rename', icon = { icon = '󰑕', color = 'blue' } },
	{ '<leader>i', group = 'iz review', icon = { icon = '', color = 'purple' } },
})
