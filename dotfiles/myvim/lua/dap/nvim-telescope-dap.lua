return {
	---------------------------------------------------------------------------
	-- TELESCOPE INTEGRATION
	---------------------------------------------------------------------------
	{
		"nvim-telescope/telescope-dap.nvim",

		dependencies = {
			"mfussenegger/nvim-dap",
			"nvim-telescope/telescope.nvim",
		},

		keys = function()
			local dap = require("telescope").extensions.dap
			local k = require("config.keymaps").DAPTelescope

			return {
				{
					k.prefix .. k.commands.key,
					dap.commands,
					mode = k.commands.modes,
					desc = k.commands.description,
				},

				{
					k.prefix .. k.configurations.key,
					dap.configurations,
					mode = k.configurations.modes,
					desc = k.configurations.description,
				},

				{
					k.prefix .. k.breakpoints.key,
					dap.list_breakpoints,
					mode = k.breakpoints.modes,
					desc = k.breakpoints.description,
				},

				{
					k.prefix .. k.variables.key,
					dap.variables,
					mode = k.variables.modes,
					desc = k.variables.description,
				},

				{
					k.prefix .. k.frames.key,
					dap.frames,
					mode = k.frames.modes,
					desc = k.frames.description,
				},
			}
		end,

		config = function()
			require("telescope").load_extension("dap")
		end,
	},
}
