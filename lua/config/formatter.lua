local conform = require("conform")

-- vim.keymap.set("n", "<leader>f", function()
-- 	conform.format({ async = true, lsp_format = "fallback" })
-- end, { desc = "[F]ormat buffer" })

conform.setup({
	notify_on_error = false,
	format_on_save = function(bufnr)
		local disable_filetypes = { c = true, cpp = true }
		local lsp_format_opt = disable_filetypes[vim.bo[bufnr].filetype] and "never" or "fallback"
		return {
			timeout_ms = 500,
			lsp_format = lsp_format_opt,
		}
	end,
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "ruff_organize_imports", "ruff_format" },
	},
})
