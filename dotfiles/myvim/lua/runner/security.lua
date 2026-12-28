return {

	---------------------------------------------------------------------------
	--  SECURITY TASK RUNNER (ONLY LAYER YOU NEED)
	---------------------------------------------------------------------------
	{
		"stevearc/overseer.nvim",

		keys = function()
			local overseer = require("overseer")
			local k = require("config.keymaps").Overseer

			local function run(cmd, name)
				overseer
					.new_task({
						cmd = cmd[1],
						args = vim.list_slice(cmd, 2),
						name = name,
					})
					:start()
			end

			return {
				{
					k.prefix .. k.run.key,
					"<cmd>OverseerRun<CR>",
					mode = k.run.modes,
					desc = k.run.description,
				},

				{
					k.prefix .. k.toggle.key,
					"<cmd>OverseerToggle<CR>",
					mode = k.toggle.modes,
					desc = k.toggle.description,
				},

				----------------------------------------------------------------
				-- SECURITY
				----------------------------------------------------------------
				{
					k.prefix .. k.snyk.key,
					function()
						run({ "snyk", "test", "--json" }, "Snyk Dependency Scan")
					end,
					mode = k.snyk.modes,
					desc = k.snyk.description,
				},

				{
					k.prefix .. k.trivy.key,
					function()
						run({ "trivy", "fs", ".", "--format", "json" }, "Trivy Filesystem Scan")
					end,
					mode = k.trivy.modes,
					desc = k.trivy.description,
				},

				{
					k.prefix .. k.semgrep.key,
					function()
						run({ "semgrep", "scan", "--config=auto", "--json" }, "Semgrep SAST")
					end,
					mode = k.semgrep.modes,
					desc = k.semgrep.description,
				},

				{
					k.prefix .. k.gitleaks.key,
					function()
						run({
							"gitleaks",
							"detect",
							"--source",
							".",
						}, "Gitleaks Secret Scan")
					end,
					mode = k.gitleaks.modes,
					desc = k.gitleaks.description,
				},

				{
					k.prefix .. k.checkov.key,
					function()
						run({ "checkov", "-d", "." }, "Checkov IaC Scan")
					end,
					mode = k.checkov.modes,
					desc = k.checkov.description,
				},
			}
		end,

		opts = {
			strategy = "toggleterm",
		},
	},
}
