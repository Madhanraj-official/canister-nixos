return {
	"johmsalas/text-case.nvim",
	config = function()
		local textcase = require("textcase")
		local wk = require("which-key")
		local nmap = vim.keymap.set

		local quick = "ga"
		local op = "ge"
		local lsp = "gr"

		wk.add({
			{ "<leader>c", group = "Case" },

			-- quick (ga style)
			{ "gau", desc = "Uppercase word" },
			{ "gal", desc = "Lowercase word" },
			{ "gas", desc = "Snake case" },
			{ "gad", desc = "Dash case" },
			{ "gac", desc = "Camel case" },
			{ "gap", desc = "Pascal case" },
			{ "gat", desc = "Title case" },
			{ "gaf", desc = "Path case" },

			-- operator (ge style)
			{ "geu", desc = "Upper operator" },
			{ "ges", desc = "Snake operator" },
			{ "gec", desc = "Camel operator" },
			{ "gep", desc = "Pascal operator" },

			-- LSP rename (gr style)
			{ "gru", desc = "LSP upper rename" },
			{ "grs", desc = "LSP snake rename" },
			{ "grc", desc = "LSP camel rename" },
			{ "grp", desc = "LSP pascal rename" },
		})
		textcase.setup({})

		---------------------------------------------------------------------
		-- 🧠 QUICK WORD (NORMAL MODE)
		---------------------------------------------------------------------
		nmap("n", quick .. "u", function()
			textcase.current_word("to_upper_case")
		end, { desc = "Uppercase word" })

		nmap("n", quick .. "l", function()
			textcase.current_word("to_lower_case")
		end, { desc = "Lowercase word" })

		nmap("n", quick .. "s", function()
			textcase.current_word("to_snake_case")
		end, { desc = "Snake case word" })

		nmap("n", quick .. "d", function()
			textcase.current_word("to_dash_case")
		end, { desc = "Dash case word" })

		nmap("n", quick .. "c", function()
			textcase.current_word("to_camel_case")
		end, { desc = "Camel case word" })

		nmap("n", quick .. "p", function()
			textcase.current_word("to_pascal_case")
		end, { desc = "Pascal case word" })

		nmap("n", quick .. "t", function()
			textcase.current_word("to_title_case")
		end, { desc = "Title case word" })

		nmap("n", quick .. "f", function()
			textcase.current_word("to_path_case")
		end, { desc = "Path case word" })

		---------------------------------------------------------------------
		-- 🧠 QUICK WORD (VISUAL MODE FIX)
		---------------------------------------------------------------------
		nmap("v", quick .. "u", function()
			textcase.operator("to_upper_case")
		end, { desc = "Uppercase selection" })

		nmap("v", quick .. "l", function()
			textcase.operator("to_lower_case")
		end, { desc = "Lowercase selection" })

		nmap("v", quick .. "s", function()
			textcase.operator("to_snake_case")
		end, { desc = "Snake case selection" })

		nmap("v", quick .. "d", function()
			textcase.operator("to_dash_case")
		end, { desc = "Dash case selection" })

		nmap("v", quick .. "c", function()
			textcase.operator("to_camel_case")
		end, { desc = "Camel case selection" })

		nmap("v", quick .. "p", function()
			textcase.operator("to_pascal_case")
		end, { desc = "Pascal case selection" })

		nmap("v", quick .. "t", function()
			textcase.operator("to_title_case")
		end, { desc = "Title case selection" })

		nmap("v", quick .. "f", function()
			textcase.operator("to_path_case")
		end, { desc = "Path case selection" })

		---------------------------------------------------------------------
		-- ⚙️ OPERATOR MODE (NORMAL + VISUAL)
		---------------------------------------------------------------------
		nmap({ "n", "v" }, op .. "u", function()
			textcase.operator("to_upper_case")
		end, { desc = "Uppercase operator" })

		nmap({ "n", "v" }, op .. "l", function()
			textcase.operator("to_lower_case")
		end, { desc = "Lowercase operator" })

		nmap({ "n", "v" }, op .. "s", function()
			textcase.operator("to_snake_case")
		end, { desc = "Snake operator" })

		nmap({ "n", "v" }, op .. "d", function()
			textcase.operator("to_dash_case")
		end, { desc = "Dash operator" })

		nmap({ "n", "v" }, op .. "c", function()
			textcase.operator("to_camel_case")
		end, { desc = "Camel operator" })

		nmap({ "n", "v" }, op .. "p", function()
			textcase.operator("to_pascal_case")
		end, { desc = "Pascal operator" })

		nmap({ "n", "v" }, op .. "t", function()
			textcase.operator("to_title_case")
		end, { desc = "Title operator" })

		nmap({ "n", "v" }, op .. "f", function()
			textcase.operator("to_path_case")
		end, { desc = "Path operator" })

		---------------------------------------------------------------------
		-- 🧬 LSP RENAME (NORMAL ONLY)
		---------------------------------------------------------------------
		nmap("n", lsp .. "u", function()
			textcase.lsp_rename("to_upper_case")
		end, { desc = "LSP upper rename" })

		nmap("n", lsp .. "l", function()
			textcase.lsp_rename("to_lower_case")
		end, { desc = "LSP lower rename" })

		nmap("n", lsp .. "s", function()
			textcase.lsp_rename("to_snake_case")
		end, { desc = "LSP snake rename" })

		nmap("n", lsp .. "c", function()
			textcase.lsp_rename("to_camel_case")
		end, { desc = "LSP camel rename" })

		nmap("n", lsp .. "p", function()
			textcase.lsp_rename("to_pascal_case")
		end, { desc = "LSP pascal rename" })

		nmap("n", lsp .. "t", function()
			textcase.lsp_rename("to_title_case")
		end, { desc = "LSP title rename" })
	end,
}

