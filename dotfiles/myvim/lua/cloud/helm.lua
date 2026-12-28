return {
	---------------------------------------------------------------------------
	-- HELM SUPPORT
	---------------------------------------------------------------------------
	{
		"towolf/vim-helm",

		ft = "helm",

		keys = function()
			local k = require("config.keymaps").Helm

			return {
				{
					k.prefix .. k.template.key,
					"<cmd>!helm template .<CR>",
					mode = k.template.modes,
					desc = k.template.description,
				},

				{
					k.prefix .. k.lint.key,
					"<cmd>!helm lint .<CR>",
					mode = k.lint.modes,
					desc = k.lint.description,
				},

				{
					k.prefix .. k.validate.key,
					"<cmd>!helm template . --debug<CR>",
					mode = k.validate.modes,
					desc = k.validate.description,
				},

				{
					k.prefix .. k.deps.key,
					"<cmd>!helm dependency build .<CR>",
					mode = k.deps.modes,
					desc = k.deps.description,
				},

				{
					k.prefix .. k.list.key,
					"<cmd>!helm list -A<CR>",
					mode = k.list.modes,
					desc = k.list.description,
				},
			}
		end,
	},
}
