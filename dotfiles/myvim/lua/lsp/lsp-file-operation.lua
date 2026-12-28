---------------------------------------------------------------------------
-- LSP FILE OPERATIONS
---------------------------------------------------------------------------
return {
	"antosha417/nvim-lsp-file-operations",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},

	keys = function()
		local k = require("config.keymaps").FileOps

		return {
			{
				k.prefix .. k.rename.key,
				function()
					vim.ui.input({ prompt = "New name: " }, function(new_name)
						if new_name then
							vim.lsp.buf.rename(new_name)
						end
					end)
				end,
				mode = k.rename.modes,
				desc = k.rename.description,
			},

			{
				k.prefix .. k.delete.key,
				function()
					local file = vim.api.nvim_buf_get_name(0)
					os.remove(file)
					vim.cmd("bd!")
				end,
				mode = k.delete.modes,
				desc = k.delete.description,
			},

			{
				k.prefix .. k.move.key,
				function()
					vim.ui.input({ prompt = "Move to: " }, function(dest)
						if dest then
							vim.fn.rename(vim.api.nvim_buf_get_name(0), dest)
							vim.cmd("edit " .. dest)
						end
					end)
				end,
				mode = k.move.modes,
				desc = k.move.description,
			},

			{
				k.prefix .. k.new.key,
				function()
					vim.ui.input({ prompt = "New file: " }, function(name)
						if name then
							vim.cmd("edit " .. name)
						end
					end)
				end,
				mode = k.new.modes,
				desc = k.new.description,
			},
		}
	end,

	opts = {},
}
