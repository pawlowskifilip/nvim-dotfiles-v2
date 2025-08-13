require("config.editor_settings")
require("config.lazy")
require("config.plugin_list")
require("config.key_mappings")
require("config.lsp_settings")
require("config.cmp_settings")
require("config.formatter")
require("config.telescope_settings")
require("config.which_key_settings")
require("config.toggle_terminal_settings")

require("nvim-treesitter.configs").setup({
	modules = {},
	sync_install = false,
	ignore_install = {},
	auto_install = true,

	ensure_installed = {
		"lua",
		"javascript",
		"json",
		"python",
		"html",
	},
	highlight = {
		enable = true,
	},
	incremental_selection = {
		enable = true,
		keymaps = {
			init_selection = "gnn", -- set to `false` to disable one of the mappings
			node_incremental = "grn",
			scope_incremental = "grc",
			node_decremental = "grm",
		},
	},
})
