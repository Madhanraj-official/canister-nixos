return {

	---------------------------------------------------------------------------
	-- CORE TEST FRAMEWORK
	---------------------------------------------------------------------------
	{
		"nvim-neotest/neotest",

		dependencies = {
			"nvim-lua/plenary.nvim",
			"antoinemadec/FixCursorHold.nvim",
			"nvim-neotest/neotest-go",
			"nvim-neotest/neotest-python",
			"rouge8/neotest-rust",
			"haydenmeade/neotest-jest",
		},

		keys = function()
			local neotest = require("neotest")
			local k = require("config.keymaps").Neotest

			return {
				{
					k.prefix .. k.run.key,
					function()
						neotest.run.run()
					end,
					mode = k.run.modes,
					desc = k.run.description,
				},

				{
					k.prefix .. k.file.key,
					function()
						neotest.run.run(vim.fn.expand("%"))
					end,
					mode = k.file.modes,
					desc = k.file.description,
				},

				{
					k.prefix .. k.suite.key,
					function()
						neotest.run.run(vim.loop.cwd())
					end,
					mode = k.suite.modes,
					desc = k.suite.description,
				},

				{
					k.prefix .. k.stop.key,
					function()
						neotest.run.stop()
					end,
					mode = k.stop.modes,
					desc = k.stop.description,
				},

				{
					k.prefix .. k.output.key,
					function()
						neotest.output.open({ enter = true })
					end,
					mode = k.output.modes,
					desc = k.output.description,
				},

				{
					k.prefix .. k.output_panel.key,
					function()
						neotest.output_panel.toggle()
					end,
					mode = k.output_panel.modes,
					desc = k.output_panel.description,
				},

				{
					k.prefix .. k.summary.key,
					function()
						neotest.summary.toggle()
					end,
					mode = k.summary.modes,
					desc = k.summary.description,
				},

				{
					k.prefix .. k.attach.key,
					function()
						neotest.run.run({
							strategy = "dap",
						})
					end,
					mode = k.attach.modes,
					desc = k.attach.description,
				},

				{
					k.prefix .. k.watch.key,
					function()
						neotest.watch.toggle(vim.fn.expand("%"))
					end,
					mode = k.watch.modes,
					desc = k.watch.description,
				},

				{
					k.prefix .. k.jump_next.key,
					function()
						neotest.jump.next({
							status = "failed",
						})
					end,
					mode = k.jump_next.modes,
					desc = k.jump_next.description,
				},

				{
					k.prefix .. k.jump_prev.key,
					function()
						neotest.jump.prev({
							status = "failed",
						})
					end,
					mode = k.jump_prev.modes,
					desc = k.jump_prev.description,
				},
			}
		end,

		opts = {
			adapters = {
				-- require("neotest-go"),
				-- require("neotest-python"),
				-- require("neotest-rust"),
				-- require("neotest-jest"),
			},

			summary = {
				enabled = true,
				follow = true,
				expand_errors = true,
			},

			output = {
				open_on_run = true,
			},
		},
	},
}
