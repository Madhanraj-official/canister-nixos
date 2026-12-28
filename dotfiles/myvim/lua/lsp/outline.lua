---------------------------------------------------------------------------
-- OUTLINE
---------------------------------------------------------------------------
return {
	"stevearc/aerial.nvim",

	cmd = {
		"AerialToggle",
		"AerialOpen",
		"AerialNavToggle",
	},

	keys = function()
		local aerial = require("aerial")
		local k = require("config.keymaps").Aerial

		return {
			{
				k.prefix .. k.toggle.key,
				"<cmd>AerialToggle<cr>",
				mode = k.toggle.modes,
				desc = k.toggle.description,
			},

			{
				k.prefix .. k.open.key,
				"<cmd>AerialOpen<cr>",
				mode = k.open.modes,
				desc = k.open.description,
			},

			{
				k.prefix .. k.focus.key,
				function()
					aerial.focus()
				end,
				mode = k.focus.modes,
				desc = k.focus.description,
			},

			{
				k.prefix .. k.next.key,
				function()
					aerial.next()
				end,
				mode = k.next.modes,
				desc = k.next.description,
			},

			{
				k.prefix .. k.prev.key,
				function()
					aerial.prev()
				end,
				mode = k.prev.modes,
				desc = k.prev.description,
			},

			{
				k.prefix .. k.jump.key,
				function()
					aerial.select()
				end,
				mode = k.jump.modes,
				desc = k.jump.description,
			},

			{
				k.prefix .. k.close.key,
				function()
					vim.cmd("AerialClose")
				end,
				mode = k.close.modes,
				desc = k.close.description,
			},
		}
	end,

	opts = {
		backends = {
			"lsp",
			"treesitter",
			"markdown",
		},
		layout = {
			default_direction = "right",
			min_width = 30,
		},
	},
}
