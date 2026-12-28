return {
	---------------------------------------------------------------------------
	-- gRPC CLI INTEGRATION (EXTERNAL TOOL)
	---------------------------------------------------------------------------
	{
		"nvim-lua/plenary.nvim",

		keys = function()
			local k = require("config.keymaps").Grpc

			return {
				{
					k.prefix .. k.call.key,
					function()
						vim.ui.input({
							prompt = "grpcurl args: ",
						}, function(input)
							if input and input ~= "" then
								vim.cmd("GrpcCall " .. input)
							end
						end)
					end,
					mode = k.call.modes,
					desc = k.call.description,
				},

				{
					k.prefix .. k.health.key,
					":GrpcCall localhost:50051 grpc.health.v1.Health/Check<CR>",
					mode = k.health.modes,
					desc = k.health.description,
				},

				{
					k.prefix .. k.list.key,
					":GrpcCall localhost:50051 list<CR>",
					mode = k.list.modes,
					desc = k.list.description,
				},
			}
		end,

		config = function()
			vim.api.nvim_create_user_command("GrpcCall", function(opts)
				local cmd = "grpcurl -plaintext " .. opts.args

				vim.fn.jobstart(cmd, {
					stdout_buffered = true,
					on_stdout = function(_, data)
						if data then
							vim.notify(table.concat(data, "\n"))
						end
					end,
				})
			end, {
				nargs = "+",
			})
		end,
	},
}
