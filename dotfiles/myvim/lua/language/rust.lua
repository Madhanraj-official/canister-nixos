return {
	{
		"mrcjkb/rustaceanvim",
		ft = { "rust" },

		keys = function()
			local k = require("config.keymaps").Rust

			return {
				{
					k.prefix .. k.runnables.key,
					function()
						vim.cmd("RustLsp runnables")
					end,
					desc = k.runnables.description,
				},

				{
					k.prefix .. k.testables.key,
					function()
						vim.cmd("RustLsp testables")
					end,
					desc = k.testables.description,
				},

				{
					k.prefix .. k.hover.key,
					function()
						vim.cmd("RustLsp hover actions")
					end,
					desc = k.hover.description,
				},
			}
		end,
	},
	---------------------------------------------------------------------------
	-- 🦀 RUST
	---------------------------------------------------------------------------
	{
		"saecki/crates.nvim",
		ft = { "toml" },

		dependencies = { "nvim-lua/plenary.nvim" },

		keys = function()
			local c = require("config.keymaps").Crates
			local crates = require("crates")

			return {
				{
					c.prefix .. c.update.key,
					function()
						crates.update_all_crates()
					end,
					mode = c.update.modes,
					desc = c.update.desc,
				},

				{
					c.prefix .. c.upgrade.key,
					function()
						crates.upgrade_all_crates()
					end,
					mode = c.upgrade.modes,
					desc = c.upgrade.desc,
				},

				{
					c.prefix .. c.reload.key,
					function()
						crates.reload()
					end,
					mode = c.reload.modes,
					desc = c.reload.desc,
				},

				{
					c.prefix .. c.hover.key,
					function()
						crates.show_popup()
					end,
					mode = c.hover.modes,
					desc = c.hover.desc,
				},
			}
		end,
		opts = {
			completion = {
				cmp = true,
			},

			lsp = {
				enabled = true,
				actions = true,
				completion = true,
				hover = true,
			},
		},
	},
}
