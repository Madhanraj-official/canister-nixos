return {
	---------------------------------------------------------------------------
	-- ANSIBLE SUPPORT
	---------------------------------------------------------------------------
	{
		"pearofducks/ansible-vim",

		ft = { "yaml.ansible" },

		keys = function()
			local k = require("config.keymaps").Ansible

			return {
				{
					k.prefix .. k.run.key,
					function()
						vim.cmd("!ansible-playbook %")
					end,
					mode = k.run.modes,
					desc = k.run.description,
					ft = "yaml.ansible",
				},

				{
					k.prefix .. k.check.key,
					function()
						vim.cmd("!ansible-playbook --check %")
					end,
					mode = k.check.modes,
					desc = k.check.description,
					ft = "yaml.ansible",
				},

				{
					k.prefix .. k.syntax.key,
					function()
						vim.cmd("!ansible-playbook --syntax-check %")
					end,
					mode = k.syntax.modes,
					desc = k.syntax.description,
					ft = "yaml.ansible",
				},

				{
					k.prefix .. k.lint.key,
					function()
						vim.cmd("!ansible-lint %")
					end,
					mode = k.lint.modes,
					desc = k.lint.description,
					ft = "yaml.ansible",
				},

				{
					k.prefix .. k.inventory.key,
					function()
						vim.cmd("!ansible-inventory --graph")
					end,
					mode = k.inventory.modes,
					desc = k.inventory.description,
					ft = "yaml.ansible",
				},
			}
		end,
	},
}
