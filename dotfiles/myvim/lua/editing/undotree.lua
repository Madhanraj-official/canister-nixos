return {
	---------------------------------------------------------------------------
	-- UNDO TREE
	---------------------------------------------------------------------------
	{
		"mbbill/undotree",

		cmd = {
			"UndotreeToggle",
			"UndotreeShow",
			"UndotreeHide",
			"UndotreeFocus",
		},

		keys = function()
			local k = require("config.keymaps").UndoTree

			return {
				{
					k.prefix .. k.toggle.key,
					"<cmd>UndotreeToggle<CR>",
					mode = k.toggle.modes,
					desc = k.toggle.description,
				},

				{
					k.prefix .. k.focus.key,
					"<cmd>UndotreeFocus<CR>",
					mode = k.focus.modes,
					desc = k.focus.description,
				},
			}
		end,
	},
}
