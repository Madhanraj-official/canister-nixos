---------------------------------------------------------------------------
-- RENAME
---------------------------------------------------------------------------
return {
	"smjonas/inc-rename.nvim",

	cmd = "IncRename",

	keys = function()
		local k = require("config.keymaps").Rename

		return {
			{
				k.prefix .. k.rename.key,
				function()
					return ":IncRename " .. vim.fn.expand("<cword>")
				end,
				expr = true,
				mode = k.rename.modes,
				desc = k.rename.description,
			},

			{
				k.prefix .. k.renameWord.key,
				function()
					return ":IncRename " .. vim.fn.expand("<cword>")
				end,
				expr = true,
				mode = k.renameWord.modes,
				desc = k.renameWord.description,
			},

			{
				k.prefix .. k.renameFile.key,
				function()
					local old = vim.api.nvim_buf_get_name(0)
					local new = vim.fn.input("New filename: ", old)

					if new ~= "" and new ~= old then
						vim.fn.rename(old, new)
						vim.cmd("edit " .. new)
					end
				end,
				mode = k.renameFile.modes,
				desc = k.renameFile.description,
			},

			{
				k.prefix .. k.renameBuffer.key,
				function()
					local name = vim.fn.input("Buffer name: ")
					if name ~= "" then
						vim.cmd("file " .. name)
					end
				end,
				mode = k.renameBuffer.modes,
				desc = k.renameBuffer.description,
			},

			{
				k.prefix .. k.renameProject.key,
				function()
					vim.notify("Project rename depends on your LSP/tooling", vim.log.levels.INFO)
				end,
				mode = k.renameProject.modes,
				desc = k.renameProject.description,
			},
		}
	end,

	opts = {},
}
