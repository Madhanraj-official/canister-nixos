return {
	---------------------------------------------------------------------------
	--  GITHUB CODESPACES SUPPORT (OPTIONAL)
	---------------------------------------------------------------------------
	{
		"dannyl39/codespaces-nvim",

		keys = function()
			local k = require("config.keymaps").Codespaces

			return {
				{
					k.prefix .. k.open.key,
					"<cmd>CodespaceOpen<CR>",
					mode = k.open.modes,
					desc = k.open.description,
				},

				{
					k.prefix .. k.list.key,
					function()
						vim.cmd("terminal gh codespace list")
					end,
					mode = k.list.modes,
					desc = k.list.description,
				},

				{
					k.prefix .. k.create.key,
					function()
						vim.cmd("terminal gh codespace create")
					end,
					mode = k.create.modes,
					desc = k.create.description,
				},

				{
					k.prefix .. k.stop.key,
					function()
						vim.cmd("terminal gh codespace stop")
					end,
					mode = k.stop.modes,
					desc = k.stop.description,
				},
			}
		end,

		config = function()
			vim.api.nvim_create_user_command("CodespaceOpen", function()
				vim.fn.jobstart({
					"gh",
					"codespace",
					"code",
				}, {
					detach = true,
				})
			end, {})
		end,
	},
}
