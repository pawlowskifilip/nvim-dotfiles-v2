return {
	-- Statusline: fast, configurable status line for Neovim
	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("lualine").setup({
				options = {
					icons_enabled = false,
					theme = "moonfly",
				},
			})
		end,
	},

	-- Fuzzy finder: search files, buffers, LSP symbols, live grep, etc.
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.8",
		dependencies = { "nvim-lua/plenary.nvim" },
	},

	-- Treesitter: better syntax parsing/highlighting, text objects, incremental selection
	{ "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

	-- Which-key: shows available keymaps as you type (discoverability/learning)
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
	},

	{ -- Autocompletion
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		dependencies = {
			{
				"L3MON4D3/LuaSnip",
				dependencies = {
					{
						"rafamadriz/friendly-snippets",
						config = function()
							require("luasnip.loaders.from_vscode").lazy_load()
						end,
					},
				},
			},
			"saadparwaiz1/cmp_luasnip",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-cmdline",
			"hrsh7th/cmp-vsnip",
			"hrsh7th/vim-vsnip",
		},
	},

	-- Linting runner: trigger external linters (on save/on demand)
	{ "mfussenegger/nvim-lint" },

	-- LSP client config: easy setup for language servers
	{ "neovim/nvim-lspconfig" },

	-- Mason: in-editor installer for LSPs/linters/formatters/debuggers
	{ "williamboman/mason.nvim" },

	-- Mason bridge for LSP: auto-configure lspconfig from Mason installs
	{ "williamboman/mason-lspconfig.nvim" },

	-- Formatter orchestrator: run formatters per filetype
	{ "mhartington/formatter.nvim" },

	-- Debugging core: DAP client + UI + auto-install via Mason
	{
		"mfussenegger/nvim-dap", -- Debug Adapter Protocol client
		dependencies = {
			"jay-babu/mason-nvim-dap.nvim", -- install debug adapters via Mason
			"rcarriga/nvim-dap-ui", -- sidebar panes for variables, stacks, etc.
			"nvim-neotest/nvim-nio", -- async/IO helpers required by dap-ui
		},
	},

	-- LazyGit integration: open LazyGit in floating window with commands
	{
		"kdheepak/lazygit.nvim",
		cmd = {
			"LazyGit",
			"LazyGitConfig",
			"LazyGitCurrentFile",
			"LazyGitFilter",
			"LazyGitFilterCurrentFile",
		},
		dependencies = { "nvim-lua/plenary.nvim" }, -- utility library
		-- tip: bind a key (e.g., <leader>gg) to :LazyGit for on-demand load
	},

	-- Lua dev UX: better Lua types/completion for Neovim APIs and third-party libs
	{
		"folke/lazydev.nvim",
		ft = "lua", -- only load for Lua files
		opts = {
			library = {
				-- Load luv (libuv) types when 'vim.uv' appears in code
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},

	-- Markdown renderer: prettifies Markdown inline (headings, lists, code blocks)
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter", -- syntax tree for markdown structure
			"nvim-tree/nvim-web-devicons", -- optional icons
		},
		opts = {}, -- defaults are good to start
	},

	-- Zen/focus mode: center buffer, hide UI noise for distraction-free writing
	{
		"folke/zen-mode.nvim",
		opts = {}, -- customize width, backdrop, integrations if needed
	},

	-- Oil: edit directories like buffers (navigate/rename/move files inline)
	{
		"stevearc/oil.nvim",
		opts = {
			view_options = {
				show_hidden = true, -- show dotfiles
			},
		},
		dependencies = { { "echasnovski/mini.icons", opts = {} } }, -- lightweight icons
	},

	-- Colorscheme: Rose Pine (sets the editor theme)
	{
		"rose-pine/neovim",
		name = "rose-pine",
		config = function()
			vim.cmd("colorscheme rose-pine") -- apply this theme
		end,
	},

	-- hardtime.nvim: forces you to use vim motions
	{
		"m4xshen/hardtime.nvim",
		lazy = false,
		dependencies = { "MunifTanjim/nui.nvim" },
		opts = {},
	},

	-- Autoformat
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
	},

	-- Adds git related signs to the gutter, as well as utilities for managing changes
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
		},
	},

	-- Highlight todo, notes, etc in comments
	{
		"folke/todo-comments.nvim",
		event = "VimEnter",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = { signs = false },
	},
}
