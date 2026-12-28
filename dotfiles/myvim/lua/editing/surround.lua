-- return {
-- 	---------------------------------------------------------------------------
-- 	-- SURROUND OPERATIONS
-- 	---------------------------------------------------------------------------
-- 	{
-- 		"kylechui/nvim-surround",
-- 		event = "VeryLazy",
--
-- 		opts = function()
-- 			local k = require("config.keymaps").Surround
--
-- 			return {
-- 				keymaps = {
-- 					normal = k.add.key,
-- 					normal_line = k.add_line.key,
--
-- 					delete = k.delete.key,
-- 					change = k.change.key,
--
-- 					visual = k.visual.key,
-- 					visual_line = k.visual_line.key,
-- 				},
-- 			}
-- 		end,
-- 	},
-- }
return {
	{
		"kylechui/nvim-surround",
		event = "VeryLazy",

		opts = {},

		keys = function()
			local k = require("config.keymaps").Surround

			return {
				-- Add surround
				{
					k.add.key,
					"<Plug>(nvim-surround-normal)",
					mode = "n",
					remap = true,
					desc = k.add.description,
				},

				-- Add surround line
				{
					k.add_line.key,
					"<Plug>(nvim-surround-normal-line)",
					mode = "n",
					remap = true,
					desc = k.add_line.description,
				},

				-- Delete surround
				{
					k.delete.key,
					"<Plug>(nvim-surround-delete)",
					mode = "n",
					remap = true,
					desc = k.delete.description,
				},

				-- Change surround
				{
					k.change.key,
					"<Plug>(nvim-surround-change)",
					mode = "n",
					remap = true,
					desc = k.change.description,
				},

				-- Visual surround
				{
					k.visual.key,
					"<Plug>(nvim-surround-visual)",
					mode = "x",
					remap = true,
					desc = k.visual.description,
				},

				-- Visual line surround
				{
					k.visual_line.key,
					"<Plug>(nvim-surround-visual-line)",
					mode = "x",
					remap = true,
					desc = k.visual_line.description,
				},
			}
		end,
	},
}
