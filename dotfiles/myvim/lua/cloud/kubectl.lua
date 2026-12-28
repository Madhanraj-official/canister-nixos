return {
	---------------------------------------------------------------------------
	-- KUBERNETES CONTROL (NEOVIM LEVEL)
	---------------------------------------------------------------------------
	{
		"ramilito/kubectl.nvim",

		cmd = { "Kubectl" },

		dependencies = {
			"nvim-lua/plenary.nvim",
		},

		keys = function()
			local k = require("config.keymaps").Kubernetes

			return {
				{
					k.prefix .. k.ui.key,
					"<cmd>Kubectl<CR>",
					mode = k.ui.modes,
					desc = k.ui.description,
				},

				{
					k.prefix .. k.pods.key,
					"<cmd>terminal kubectl get pods -A<CR>",
					mode = k.pods.modes,
					desc = k.pods.description,
				},

				{
					k.prefix .. k.deployments.key,
					"<cmd>terminal kubectl get deployments -A<CR>",
					mode = k.deployments.modes,
					desc = k.deployments.description,
				},

				{
					k.prefix .. k.services.key,
					"<cmd>terminal kubectl get svc -A<CR>",
					mode = k.services.modes,
					desc = k.services.description,
				},

				{
					k.prefix .. k.namespaces.key,
					"<cmd>terminal kubectl get namespaces<CR>",
					mode = k.namespaces.modes,
					desc = k.namespaces.description,
				},

				{
					k.prefix .. k.nodes.key,
					"<cmd>terminal kubectl get nodes<CR>",
					mode = k.nodes.modes,
					desc = k.nodes.description,
				},

				{
					k.prefix .. k.events.key,
					"<cmd>terminal kubectl get events -A --sort-by=.metadata.creationTimestamp<CR>",
					mode = k.events.modes,
					desc = k.events.description,
				},

				{
					k.prefix .. k.contexts.key,
					"<cmd>terminal kubectl config get-contexts<CR>",
					mode = k.contexts.modes,
					desc = k.contexts.description,
				},

				{
					k.prefix .. k.logs.key,
					function()
						vim.ui.input({
							prompt = "Pod name: ",
						}, function(pod)
							if pod and pod ~= "" then
								vim.cmd("terminal kubectl logs -f " .. pod)
							end
						end)
					end,
					mode = k.logs.modes,
					desc = k.logs.description,
				},
			}
		end,

		opts = {},
	},
}
