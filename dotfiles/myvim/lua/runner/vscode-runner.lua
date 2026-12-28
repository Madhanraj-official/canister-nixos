return {
	"EthanJWright/vs-tasks.nvim",
	dependencies = {
		"nvim-lua/popup.nvim",
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
	},
	config = function()
		local vstask = require("vstask")

		local function exists(path)
			return vim.fn.filereadable(path) == 1
		end

		local cwd = vim.fn.getcwd()

		local nvim_tasks = cwd .. "/.nvim/tasks.json"
		local vscode_tasks = cwd .. "/.vscode/tasks.json"

		-- priority: .nvim > .vscode
		if exists(nvim_tasks) then
			vstask.setup({
				config_dir = ".nvim",
				cache_json_conf = true,
			})
		else
			vstask.setup({
				config_dir = ".vscode",
				cache_json_conf = true,
			})
		end

		-- telescope extension (after setup)
		require("telescope").load_extension("vstask")

		local vstask_telescope = require("telescope").extensions.vstask

		local function btn(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { desc = desc })
		end

		btn("<leader>v1", vstask_telescope.tasks, "VS Tasks")
		btn("<leader>v<2>", vstask_telescope.inputs, "VS Inputs")
		btn("<leader>v3", vstask_telescope.jobs, "VS Jobs")
		btn("<leader>v4", vstask_telescope.clear_inputs, "VS Clear Inputs")
		btn("<leader>v5", vstask_telescope.cleanup_completed_jobs, "VS Cleanup Jobs")
		btn("<leader>v6", vstask_telescope.launch, "VS Launch")
		btn("<leader>v7", vstask_telescope.command, "VS Command")
	end,
}
