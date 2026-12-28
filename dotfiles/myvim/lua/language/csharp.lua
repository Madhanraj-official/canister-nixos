return {
	{
		"iabdelkareem/csharp.nvim",
		ft = { "cs", "razor" },

		enabled = true, --  switch true if using OmniSharp

		dependencies = {
			"williamboman/mason.nvim",
			"mfussenegger/nvim-dap",
			"Tastyep/structlog.nvim", -- recommended by plugin
		},

		config = function()
			require("mason").setup()
			local keymap = require("config.keymaps").CSharp

			require("csharp").setup({
				lsp = {
					omnisharp = {
						enable = true,

						-- IMPORTANT: keep default unless you installed manually
						cmd_path = nil,

						default_timeout = 1000,
						enable_editor_config_support = true,
						organize_imports = true,
						load_projects_on_demand = false,
						enable_analyzers_support = true,
						enable_import_completion = true,
						include_prerelease_sdks = true,
						analyze_open_documents_only = false,
						enable_package_auto_restore = true,
						debug = false,
					},

					roslyn = {
						enable = true, --  disabled in OmniSharp mode
						cmd_path = nil,
					},
				},

				dap = {
					adapter_name = nil,
				},

				logging = {
					level = "INFO",
				},
			})

			-- helpful keymaps
			vim.keymap.set(keymap.run.modes, keymap.prefix .. "d", function()
				require("csharp").debug_project()
			end, { desc = "Debug .NET Project" })

			vim.keymap.set(keymap.run.modes, keymap.prefix .. "r", function()
				require("csharp").run_project()
			end, { desc = "Run .NET Project" })

			vim.keymap.set(keymap.run.modes, keymap.prefix .. "f", function()
				require("csharp").fix_usings()
			end, { desc = "Fix Usings" })
		end,
	},

	{
		"seblyng/roslyn.nvim",
		ft = { "cs", "razor" },

		enabled = true, -- 👈 turn OFF if using csharp.nvim

		config = function()
			require("roslyn").setup({
				filewatching = "auto",
				broad_search = false,
				silent = false,
			})

			-- LSP tuning (IMPORTANT correct method)
			vim.lsp.config("roslyn", {
				settings = {
					["csharp|background_analysis"] = {
						dotnet_analyzer_diagnostics_scope = "fullSolution",
						dotnet_compiler_diagnostics_scope = "fullSolution",
					},

					["csharp|inlay_hints"] = {
						csharp_enable_inlay_hints_for_implicit_variable_types = true,
						csharp_enable_inlay_hints_for_implicit_object_creation = true,
					},

					["csharp|code_lens"] = {
						dotnet_enable_references_code_lens = true,
						dotnet_enable_tests_code_lens = true,
					},

					["csharp|formatting"] = {
						dotnet_organize_imports_on_format = true,
					},
				},
			})
		end,
	},
}
