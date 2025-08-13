require("mason").setup()
require("mason-nvim-dap").setup()
require("mason-lspconfig").setup()

-- lua_ls config
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
		},
	},
})

vim.lsp.enable("lua_ls")
vim.lsp.enable("jsonls")
vim.lsp.enable("ts_ls")
vim.lsp.enable("html")
vim.lsp.enable("eslint")

local capabilities = require("cmp_nvim_lsp").default_capabilities()
vim.lsp.config("*", {
	capabilities = capabilities,
})

-- Use LspAttach autocommand to only map the following keys
-- after the language server attaches to the current buffer
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", {}),
	callback = function(ev)
		local map = function(keys, func, desc)
			vim.keymap.set("n", keys, func, { buffer = ev.buf, desc = "Lsp: " .. desc })
		end

		local tele = require("telescope.builtin")
		-- Jump to the definition of the word under your cursor.
		--  To jump back, press <C-t>.
		map("gd", tele.lsp_definitions, "[G]oto [D]efinition")

		-- Fuzzy find all the symbols in your current document.
		--  Symbols are things like variables, functions, types, etc.
		map("<leader>ls", tele.lsp_document_symbols, "[L]SP [S]ymbols")

		-- Fuzzy find all the symbols in your current workspace.
		--  Similar to document symbols, except searches over your entire project.
		map("<leader>lw", tele.lsp_dynamic_workspace_symbols, "[L]SP [W]orkspace symbols")

		-- Jump to the type of the word under your cursor.
		--  Useful when you're not sure what type a variable is and you want to see
		--  the definition of its *type*, not where it was *defined*.
		map("<leader>lt", tele.lsp_type_definitions, "[L]SP [T]ype definition")

		-- Find references for the word under your cursor.
		map("gr", tele.lsp_references, "[G]oto [R]eferences")

		-- Jump to the implementation of the word under your cursor.
		--  Useful when your language has ways of declaring types without an actual implementation.
		map("<leader>li", tele.lsp_implementations, "[L]SP [I]mplementations")

		-- Shows documentation, type information, and other details for the symbol under the cursor
		map("K", vim.lsp.buf.hover, "hover")

		-- Displays the active function or method’s signature, including parameter names and types,
		-- while the cursor is inside the function call. Useful for knowing which arguments to provide.
		map("<leader>lh", vim.lsp.buf.signature_help, "[L]SP Signature help")

		-- Rename the variable under your cursor.
		--  Most Language Servers support renaming across files, etc.
		map("<leader>lr", vim.lsp.buf.rename, "[L]SP [R]ename")

		-- Execute a code action, usually your cursor needs to be on top of an error
		-- or a suggestion from your LSP for this to activate.
		map("<leader>la", vim.lsp.buf.code_action, "[L]SP Code [A]ction")

		-- WARN: This is not Goto Definition, this is Goto Declaration.
		--  For example, in C this would take you to the header.
		map("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

		map("<leader>ld", vim.diagnostic.open_float, "[L]SP [D]iagnostics")
		-- map("<leader>wf", vim.lsp.buf.format, "format")

		vim.keymap.set("v", "<leader>ca", vim.lsp.buf.code_action, { buffer = ev.buf, desc = "Lsp: code_action" })

		local dap = require("dap")
		map("<leader>dt", dap.toggle_breakpoint, "Toggle Break")
		map("<leader>dc", dap.continue, "Continue")
		map("<leader>dr", dap.repl.open, "Inspect")
		map("<leader>dk", dap.terminate, "Kill")

		map("<leader>dso", dap.step_over, "Step Over")
		map("<leader>dsi", dap.step_into, "Step Into")
		map("<leader>dsu", dap.step_out, "Step Out")
		map("<leader>dl", dap.run_last, "Run Last")

		local dapui = require("dapui")
		map("<leader>duu", dapui.open, "open ui")
		map("<leader>duc", dapui.close, "open ui")
	end,
})

require("mason-nvim-dap").setup({
	ensure_installed = { "cppdbg" },
	automatic_installation = true,
	handlers = {
		function(config)
			require("mason-nvim-dap").default_setup(config)
		end,
	},
})

local dap = require("dap")
require("dapui").setup()

dap.configurations.cpp = {
	{
		name = "Launch file",
		type = "cppdbg",
		request = "launch",
		program = function()
			return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
		end,
		cwd = "${workspaceFolder}",
		stopAtEntry = true,
	},
	{
		name = "Attach to gdbserver :1234",
		type = "cppdbg",
		request = "launch",
		MIMode = "gdb",
		miDebuggerServerAddress = "localhost:1234",
		miDebuggerPath = "/usr/bin/gdb",
		cwd = "${workspaceFolder}",
		program = function()
			return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
		end,
	},
}
