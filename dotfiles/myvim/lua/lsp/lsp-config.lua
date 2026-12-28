return {
	{
		"neovim/nvim-lspconfig",
		opt = {},
		config = function()
			local k = require("config.keymaps").LSP
			local map = vim.keymap.set

			-- helper
			local function bind(def, fn)
				map(def.modes, k.prefix .. def.key, fn, { desc = def.description })
			end

			-- =========================================================
			-- NAVIGATION
			-- =========================================================
			bind(k.definition, vim.lsp.buf.definition)
			bind(k.references, vim.lsp.buf.references)
			bind(k.implementation, vim.lsp.buf.implementation)
			bind(k.hover, vim.lsp.buf.hover)
			bind(k.signature_help, vim.lsp.buf.signature_help)

			-- =========================================================
			-- ACTIONS
			-- =========================================================
			bind(k.rename, vim.lsp.buf.rename)
			bind(k.code_action, vim.lsp.buf.code_action)

			bind(k.format, function()
				vim.lsp.buf.format({ async = true })
			end)

			-- =========================================================
			-- DIAGNOSTICS
			-- =========================================================
			bind(k.diagnostic_open, vim.diagnostic.open_float)

			bind(k.diagnostic_next, function()
				vim.diagnostic.jump({ count = 1 })
			end)

			bind(k.diagnostic_prev, function()
				vim.diagnostic.jump({ count = -1 })
			end)

			bind(k.diagnostic_list, vim.diagnostic.setloclist)

			-- =========================================================
			-- WORKSPACE
			-- =========================================================
			bind(k.add_workspace_folder, vim.lsp.buf.add_workspace_folder)
			bind(k.remove_workspace_folder, vim.lsp.buf.remove_workspace_folder)

			bind(k.list_workspace_folders, function()
				print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
			end)

			-- =========================================================
			-- CONTROL
			-- =========================================================
			bind(k.restart, function()
				vim.cmd("LspRestart")
			end)

			bind(k.info, function()
				vim.cmd("LspInfo")
			end)
		end,
	},
}
