---------------------------------------------------------------------------
--  MODERN TERMINAL MANAGER
---------------------------------------------------------------------------
return {
	"akinsho/toggleterm.nvim",

	version = "*",

	keys = function()
		local Terminal = require("toggleterm.terminal").Terminal
		local k = require("config.keymaps").ToggleTerm

		local lazygit = Terminal:new({
			cmd = "lazygit",
			hidden = true,
			direction = "float",
		})

		local node = Terminal:new({
			cmd = "node",
			hidden = true,
		})

		local python = Terminal:new({
			cmd = "python",
			hidden = true,
		})

		return {
			{
				k.prefix .. k.toggle.key,
				"<cmd>ToggleTerm<CR>",
				mode = k.toggle.modes,
				desc = k.toggle.description,
			},

			{
				k.prefix .. k.float.key,
				"<cmd>ToggleTerm direction=float<CR>",
				mode = k.float.modes,
				desc = k.float.description,
			},

			{
				k.prefix .. k.horizontal.key,
				"<cmd>ToggleTerm direction=horizontal<CR>",
				mode = k.horizontal.modes,
				desc = k.horizontal.description,
			},

			{
				k.prefix .. k.vertical.key,
				"<cmd>ToggleTerm direction=vertical size=80<CR>",
				mode = k.vertical.modes,
				desc = k.vertical.description,
			},

			{
				k.prefix .. k.lazygit.key,
				function()
					lazygit:toggle()
				end,
				mode = k.lazygit.modes,
				desc = k.lazygit.description,
			},

			{
				k.prefix .. k.node.key,
				function()
					node:toggle()
				end,
				mode = k.node.modes,
				desc = k.node.description,
			},

			{
				k.prefix .. k.python.key,
				function()
					python:toggle()
				end,
				mode = k.python.modes,
				desc = k.python.description,
			},
		}
	end,

	opts = {
		open_mapping = [[<C-\>]],
		shade_terminals = true,
		direction = "float",

		float_opts = {
			border = "rounded",
		},
	},
}
