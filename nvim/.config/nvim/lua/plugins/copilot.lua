require('copilot').setup({
	suggestion = {
		enabled = true,
		auto_trigger = true, -- yazarken otomatik öneri göster
		keymap = {
			accept = false,        -- kabul tuşu blink.lua içinde Tab ile yönetiliyor
			accept_word = false,
			accept_line = false,
			next = '<C-Down>',     -- sonraki öneri
			prev = '<C-Up>',       -- önceki öneri
			dismiss = '<C-]>',     -- öneriyi kapat
		},
	},
	panel = { enabled = false },
	filetypes = {
		yaml = true,
		markdown = true,
		['*'] = true,
	},
})
