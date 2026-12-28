return {

	---------------------------------------------------------------------------
	--  TOOLCHAIN / RUNTIME MANAGER (CORE INFRA LAYER)
	---------------------------------------------------------------------------
	{
		"https://plugins.ejri.dev/mise.nvim",

		keys = function()
			local k = require("config.keymaps").Mise

			return {
				{
					k.prefix .. k.refresh.key,
					function()
						require("mise").refresh()
					end,
					mode = k.refresh.modes,
					desc = k.refresh.description,
				},

				{
					k.prefix .. k.info.key,
					function()
						vim.cmd("Mise")
					end,
					mode = k.info.modes,
					desc = k.info.description,
				},
			}
		end,

		opts = {},
	},
}
