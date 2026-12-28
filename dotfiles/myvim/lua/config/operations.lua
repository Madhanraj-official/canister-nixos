local keymaps = require("config.keymaps")
local keymap = vim.keymap

---------------------------------------------------------------------
-- SAVE ALL + QUIT ALL
---------------------------------------------------------------------
local session = keymaps.Session
keymap.set(session.quit.modes, session.prefix .. session.quit.key, function()
	vim.cmd("wa") -- save all buffers
	vim.cmd("qa!") -- quit all
end, { desc = session.quit.description })

-- vim.api.nvim_create_user_command("ReloadConfig", function()
-- 	-- 1. Clear Lua module cache (important)
-- 	for name, _ in pairs(package.loaded) do
-- 		if name:match("^config") or name:match("^plugins") then
-- 			package.loaded[name] = nil
-- 		end
-- 	end
--
-- 	-- 2. Reload init.lua
-- 	dofile(vim.env.MYVIMRC)
--
-- 	print("🔥 Full Neovim config reloaded")
-- end, {})
--
-- vim.api.nvim_create_autocmd("BufEnter", {
-- 	callback = function()
-- 		local buf = vim.api.nvim_get_current_buf()
--
-- 		local name = vim.api.nvim_buf_get_name(buf)
-- 		local bt = vim.bo[buf].buftype
--
-- 		-- detect [No Name] buffer
-- 		if name == "" and bt == "" and vim.bo[buf].filetype == "" then
-- 			vim.schedule(function()
-- 				-- if other real buffers exist, just close it
-- 				for _, b in ipairs(vim.api.nvim_list_bufs()) do
-- 					if vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted and vim.api.nvim_buf_get_name(b) ~= "" then
-- 						vim.cmd("bd")
-- 						return
-- 					end
-- 				end
--
-- 				-- otherwise show dashboard
-- 				vim.cmd("Snacks dashboard")
-- 			end)
-- 		end
-- 	end,
-- })
--
--
-- =========================
-- SPLIT CREATION (ALT)
-- =========================
local window_prefix = "<C"
local window_prefix1 = "<A"
vim.keymap.set("n", window_prefix .. "-v>", "<C-w>v", { desc = "Vertical Split" })
vim.keymap.set("n", window_prefix .. "-x>", "<C-w>s", { desc = "Horizontal Split" })

-- (optional hjkl version)
vim.keymap.set("n", window_prefix .. "-h>", "<C-w>h")
vim.keymap.set("n", window_prefix .. "-j>", "<C-w>j")
vim.keymap.set("n", window_prefix .. "-k>", "<C-w>k")
vim.keymap.set("n", window_prefix .. "-l>", "<C-w>l")

-- =========================
-- RESIZE SPLITS
-- =========================
vim.keymap.set("n", window_prefix1 .. "-h>", "<C-w><") -- shrink width
vim.keymap.set("n", window_prefix1 .. "-j>", "<C-w>>") -- expand width
vim.keymap.set("n", window_prefix1 .. "-k>", "<C-w>-") -- shrink height
vim.keymap.set("n", window_prefix1 .. "-l>", "<C-w>+") -- expand height
--- .nvim local config
local dir = vim.fn.getcwd() .. "/.nvim"

vim.fn.mkdir(dir, "p")

local launch_json =
	'{"version":"0.2.0","configurations":[{"name":"Debug Rust (lldb)","type":"lldb","request":"launch","program":"${workspaceFolder}/target/debug/my_app","args":[],"cwd":"${workspaceFolder}","stopOnEntry":false},{"name":"Run Node App","type":"node","request":"launch","program":"${workspaceFolder}/index.js","cwd":"${workspaceFolder}"},{"name":"Run Python file","type":"python","request":"launch","program":"${file}","console":"integratedTerminal"}]}'

local task_json =
	'{"version":"2.0.0","tasks":[{"label":"build project","type":"shell","command":"make","group":"build","problemMatcher":[]},{"label":"run project","type":"shell","command":"make run","group":"test","problemMatcher":[]},{"label":"run cargo","type":"shell","command":"cargo run","group":"build"},{"label":"test cargo","type":"shell","command":"cargo test","group":"test"}]}'

local config_local = 'vim.cmd.colorscheme("catppuccin")\n'

local files = {
	"plugin.lua",
	"config.lua",
	"operation.lua",
	"tasks.json",
	"launch.json",
}

local function write_file(path, content)
	if vim.fn.filereadable(path) == 0 then
		local fd = io.open(path, "w")
		if fd then
			fd:write(content)
			fd:close()
		end
	end
end

for _, file in ipairs(files) do
	local path = dir .. "/" .. file

	if file == "plugin.lua" then
		write_file(path, "return {}\n")
	elseif file == "launch.json" then
		write_file(path, launch_json)
	elseif file == "tasks.json" then
		write_file(path, task_json)
	elseif file == "config.lua" then
		write_file(path, config_local)
	elseif file == "operation.lua" then
		write_file(path, "-- operations\n")
	end
end

