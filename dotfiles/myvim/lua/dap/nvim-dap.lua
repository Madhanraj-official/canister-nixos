return {
	"mfussenegger/nvim-dap",

	keys = function()
		local dap = require("dap")
		local k = require("config.keymaps").DAP

		return {
			{
				k.prefix .. k.continue.key,
				dap.continue,
				mode = k.continue.modes,
				desc = k.continue.description,
			},

			{
				k.prefix .. k.runLast.key,
				dap.run_last,
				mode = k.runLast.modes,
				desc = k.runLast.description,
			},

			{
				k.prefix .. k.toggleBreakpoint.key,
				dap.toggle_breakpoint,
				mode = k.toggleBreakpoint.modes,
				desc = k.toggleBreakpoint.description,
			},

			{
				k.prefix .. k.conditionalBreakpoint.key,
				function()
					dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
				end,
				mode = k.conditionalBreakpoint.modes,
				desc = k.conditionalBreakpoint.description,
			},

			{
				k.prefix .. k.stepOver.key,
				dap.step_over,
				mode = k.stepOver.modes,
				desc = k.stepOver.description,
			},

			{
				k.prefix .. k.stepInto.key,
				dap.step_into,
				mode = k.stepInto.modes,
				desc = k.stepInto.description,
			},

			{
				k.prefix .. k.stepOut.key,
				dap.step_out,
				mode = k.stepOut.modes,
				desc = k.stepOut.description,
			},

			{
				k.prefix .. k.terminate.key,
				dap.terminate,
				mode = k.terminate.modes,
				desc = k.terminate.description,
			},

			{
				k.prefix .. k.repl.key,
				dap.repl.open,
				mode = k.repl.modes,
				desc = k.repl.description,
			},

			{
				k.prefix .. k.evaluate.key,
				function()
					require("dapui").eval()
				end,
				mode = k.evaluate.modes,
				desc = k.evaluate.description,
			},
		}
	end,

	config = function()
		local dap = require("dap")

		dap.adapters.lldb = {
			type = "executable",
			command = "lldb-vscode",
			name = "lldb",
		}

		dap.configurations.rust = {
			{
				name = "Debug Rust",
				type = "lldb",
				request = "launch",
				program = function()
					return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
				end,
				cwd = "${workspaceFolder}",
				stopOnEntry = false,
			},
		}
	end,
}
