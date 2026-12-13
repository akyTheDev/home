require('gitsigns').setup({
	on_attach = function(bufnr)
		local gs = require('gitsigns')
		local function map(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
		end

		map('n', ']c', function() gs.nav_hunk('next') end, 'Next hunk')
		map('n', '[c', function() gs.nav_hunk('prev') end, 'Previous hunk')
		map('n', '<leader>gs', gs.stage_hunk, 'Stage hunk')
		map('n', '<leader>gr', gs.reset_hunk, 'Reset hunk')
		map('n', '<leader>gp', gs.preview_hunk, 'Preview hunk')
		map('n', '<leader>gb', gs.blame_line, 'Blame line')
		map('n', '<leader>gd', gs.diffthis, 'Diff against index')
	end,
})
