-- Telescope Setup
local actions = require("telescope.actions")

require("telescope").setup({
	defaults = {
		layout_strategy = "vertical",
	},
	pickers = {
		buffers = {
			mappings = {
				-- delete buffer from telescope level
				i = { ["<C-d>"] = actions.delete_buffer },
			},
		},
	},
})
