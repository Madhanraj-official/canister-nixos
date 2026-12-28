return {

	---------------------------------------------------------------------------
	--  TASK RUNNER SYSTEM (VSCode / JetBrains STYLE)
	---------------------------------------------------------------------------
	{
		"stevearc/overseer.nvim",

		cmd = {
			"OverseerRun",
			"OverseerToggle",
			"OverseerTaskAction",
			"OverseerQuickAction",
		},

		keys = function()
			local overseer = require("overseer")
			local k = require("config.keymaps").Tasks

			return {
				{
					k.prefix .. k.run.key,
					"<cmd>OverseerRun<CR>",
					mode = k.run.modes,
					desc = k.run.description,
				},

				{
					k.prefix .. k.toggle.key,
					"<cmd>OverseerToggle<CR>",
					mode = k.toggle.modes,
					desc = k.toggle.description,
				},

				{
					k.prefix .. k.task_action.key,
					"<cmd>OverseerTaskAction<CR>",
					mode = k.task_action.modes,
					desc = k.task_action.description,
				},

				{
					k.prefix .. k.quick_action.key,
					"<cmd>OverseerQuickAction<CR>",
					mode = k.quick_action.modes,
					desc = k.quick_action.description,
				},

				{
					k.prefix .. k.restart.key,
					function()
						overseer.run_action(overseer.list_tasks()[1], "restart")
					end,
					mode = k.restart.modes,
					desc = k.restart.description,
				},

				{
					k.prefix .. k.build.key,
					"<cmd>OverseerRun build<CR>",
					mode = k.build.modes,
					desc = k.build.description,
				},

				{
					k.prefix .. k.test.key,
					"<cmd>OverseerRun test<CR>",
					mode = k.test.modes,
					desc = k.test.description,
				},

				{
					k.prefix .. k.open_output.key,
					"<cmd>OverseerOpen<CR>",
					mode = k.open_output.modes,
					desc = k.open_output.description,
				},
			}
		end,

		opts = {
			strategy = "toggleterm",
			templates = { "builtin" },
		},
	},
}
