return {
	{
		"rcarriga/nvim-dap-ui",
		dependencies = {
			"mfussenegger/nvim-dap",
			"nvim-neotest/nvim-nio",
		},

		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			dapui.setup({
				icons = {
					expanded = "󰅀",
					collapsed = "󰅂",
					current_frame = "󰁕",
				},

				mappings = {
					expand = { "<CR>", "<2-LeftMouse>" },
					open = "o",
					remove = "d",
					edit = "e",
					repl = "r",
					toggle = "t",
				},

				element_mappings = {},

				expand_lines = true,
				force_buffers = true,

				floating = {
					max_height = nil,
					max_width = nil,
					border = "rounded",

					mappings = {
						close = { "q", "<Esc>" },
					},
				},

				controls = {
					enabled = true,
					element = "repl",

					icons = {
						play = "󰐊",
						pause = "󰏤",
						step_into = "󰆹",
						step_over = "󰆷",
						step_out = "󰆸",
						step_back = "󰁯",
						run_last = "󰑖",
						terminate = "󰜉",
						disconnect = "󰿅",
					},
				},

				render = {
					max_type_length = nil,
					max_value_lines = 100,
				},

				layouts = {
					{
						position = "left",
						size = 40,

						elements = {
							{
								id = "scopes",
								size = 0.40,
							},
							{
								id = "watches",
								size = 0.20,
							},
							{
								id = "breakpoints",
								size = 0.20,
							},
							{
								id = "stacks",
								size = 0.20,
							},
						},
					},

					{
						position = "bottom",
						size = 12,

						elements = {
							{
								id = "repl",
								size = 0.5,
							},
							{
								id = "console",
								size = 0.5,
							},
						},
					},
				},
			})

			------------------------------------------------------------------
			-- Auto Open / Close
			------------------------------------------------------------------

			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end

			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end

			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end

			dap.listeners.before.disconnect["dapui_config"] = function()
				dapui.close()
			end

			------------------------------------------------------------------
			-- Signs
			------------------------------------------------------------------

			vim.fn.sign_define("DapBreakpoint", {
				text = "󰃤",
				texthl = "DiagnosticSignError",
				linehl = "",
				numhl = "",
			})

			vim.fn.sign_define("DapBreakpointCondition", {
				text = "󰘥",
				texthl = "DiagnosticSignWarn",
				linehl = "",
				numhl = "",
			})

			vim.fn.sign_define("DapBreakpointRejected", {
				text = "󰅙",
				texthl = "DiagnosticSignError",
				linehl = "",
				numhl = "",
			})

			vim.fn.sign_define("DapStopped", {
				text = "󰁕",
				texthl = "DiagnosticSignInfo",
				linehl = "Visual",
				numhl = "DiagnosticSignInfo",
			})

			vim.fn.sign_define("DapLogPoint", {
				text = "󰌶",
				texthl = "DiagnosticSignHint",
				linehl = "",
				numhl = "",
			})
		end,
	},
}
