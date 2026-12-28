return {
	---------------------------------------------------------------------------
	-- HIGHLIGHT WORDS UNDER CURSOR
	---------------------------------------------------------------------------
	{
		"RRethy/vim-illuminate",
		event = "VeryLazy",

		keys = function()
			local k = require("config.keymaps").Illuminate

			local enabled = true

			return {
				{
					k.prefix .. k.next_reference.key,
					function()
						require("illuminate").goto_next_reference(false)
					end,
					mode = k.next_reference.modes,
					desc = k.next_reference.description,
				},

				{
					k.prefix .. k.prev_reference.key,
					function()
						require("illuminate").goto_prev_reference(false)
					end,
					mode = k.prev_reference.modes,
					desc = k.prev_reference.description,
				},

				{
					k.prefix .. k.toggle.key,
					function()
						local illuminate = require("illuminate")

						enabled = not enabled

						if enabled then
							illuminate.resume_buf()
							vim.notify("Illuminate Enabled")
						else
							illuminate.pause_buf()
							vim.notify("Illuminate Disabled")
						end
					end,
					mode = k.toggle.modes,
					desc = k.toggle.description,
				},
			}
		end,

		config = function()
			require("illuminate").configure({
				delay = 200,
				filetypes_denylist = {
					"alpha",
					"dashboard",
					"neo-tree",
					"TelescopePrompt",
				},
			})
		end,
	},
}
