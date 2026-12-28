return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		config = function()
			require("mason-tool-installer").setup({
				ensure_installed = {
					-- JS ecosystem
					"eslint_d",

					-- Python
					"ruff",
					"mypy",

					-- Shell
					"shellcheck",

					-- Lua
					"luacheck",

					-- Web
					"stylelint",
					"htmlhint",

					-- Markdown
					"markdownlint-cli2",
					"vale",

					-- DevOps
					"yamllint",
					"hadolint",
					"jsonlint",

					-- Git
					"commitlint",

					-- C/C++
					-- "cppcheck",
					"cpplint",

					-- Go
					-- "golangci_lint",

					-- Rust
					-- "clippy",

					-- PHP
					"phpcs",
					"phpstan",

					-- Ruby
					"rubocop",

					-- Java/Kotlin
					"checkstyle",
					"ktlint",

					-- SQL
					"sqlfluff",
				},
				auto_update = false,
				run_on_start = true,
			})
		end,
	},
}
