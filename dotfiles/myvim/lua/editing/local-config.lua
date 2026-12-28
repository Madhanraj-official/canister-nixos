return {
	"klen/nvim-config-local",
	config = function()
		require("config-local").setup({
			-- Default options (optional)

			-- Config file patterns to load (lua supported)
			config_files = {
				".nvim.lua",
				".nvimrc",
				".exrc",
				".nvim/config.lua",
				".nvim/operation.lua",
			},

			-- Where the plugin keeps files data
			hashfile = vim.fn.stdpath("data") .. "/config-local",

			autocommands_create = true, -- Create autocommands (VimEnter, DirectoryChanged)
			commands_create = true, -- Create commands (ConfigLocalSource, ConfigLocalEdit, ConfigLocalTrust, ConfigLocalDeny)
			silent = false, -- Disable plugin messages (Config loaded/denied)
			lookup_parents = false, -- Lookup config files in parent directories
		})
		local path = vim.fn.getcwd() .. "/.nvim/plugins.lua"

		if vim.fn.filereadable(path) == 1 then
			local plugins = dofile(path)

			require("lazy").load({
				plugins = vim.tbl_map(function(p)
					return p[1]
				end, plugins),
			})
		end
	end,
}
