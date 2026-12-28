return {
	---------------------------------------------------------------------------
	-- TERRAFORM (IAC)
	---------------------------------------------------------------------------
	{
		"hashivim/vim-terraform",

		ft = { "terraform" },

		init = function()
			vim.g.terraform_fmt_on_save = 1
		end,

		keys = function()
			local k = require("config.keymaps").Terraform

			return {
				{
					k.prefix .. k.init.key,
					"<cmd>terminal terraform init<CR>",
					mode = k.init.modes,
					desc = k.init.description,
				},

				{
					k.prefix .. k.validate.key,
					"<cmd>terminal terraform validate<CR>",
					mode = k.validate.modes,
					desc = k.validate.description,
				},

				{
					k.prefix .. k.plan.key,
					"<cmd>terminal terraform plan<CR>",
					mode = k.plan.modes,
					desc = k.plan.description,
				},

				{
					k.prefix .. k.apply.key,
					"<cmd>terminal terraform apply<CR>",
					mode = k.apply.modes,
					desc = k.apply.description,
				},

				{
					k.prefix .. k.destroy.key,
					"<cmd>terminal terraform destroy<CR>",
					mode = k.destroy.modes,
					desc = k.destroy.description,
				},

				{
					k.prefix .. k.fmt.key,
					"<cmd>terminal terraform fmt -recursive<CR>",
					mode = k.fmt.modes,
					desc = k.fmt.description,
				},

				{
					k.prefix .. k.state.key,
					"<cmd>terminal terraform state list<CR>",
					mode = k.state.modes,
					desc = k.state.description,
				},

				{
					k.prefix .. k.output.key,
					"<cmd>terminal terraform output<CR>",
					mode = k.output.modes,
					desc = k.output.description,
				},
			}
		end,
	},
}
