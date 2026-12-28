
vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = "always",
	},
})

-- ============================================================
-- FILETYPE ASSOCIATIONS
-- ============================================================
vim.filetype.add({
	extension = {
		mojo = "mojo",
		odin = "odin",
		gleam = "gleam",
		capnp = "capnp",
		proto = "proto",
		wgsl = "wgsl",
		wat = "wat",
		wasm = "wasm",
		just = "just",
		mdx = "mdx",
		http = "http",
		prisma = "prisma",
		hcl = "hcl",
		tf = "terraform",
		nix = "nix",
		vala = "vala",
		fs = "fsharp",
		fsx = "fsharp",
		fsi = "fsharp",
		ps1 = "ps1",
		psm1 = "ps1",
		psd1 = "ps1",
		dart = "dart",
		kt = "kotlin",
		kts = "kotlin",
		swift = "swift",
		scala = "scala",
		sbt = "scala",
		ex = "elixir",
		exs = "elixir",
		heex = "elixir",
		eex = "elixir",
		erl = "erlang",
		hs = "haskell",
		lhs = "haskell",
		cabal = "cabal",
		clj = "clojure",
		cljs = "clojure",
		cljc = "clojure",
		edn = "clojure",
		nim = "nim",
		nims = "nim",
		zig = "zig",
		zir = "zig",
		php = "php",
		blade = "php",
		cs = "cs",
		cshtml = "cshtml",
		csproj = "xml",
		sln = "xml",
		vue = "vue",
		svelte = "svelte",
		astro = "astro",
		scss = "scss",
		sass = "scss",
		less = "less",
		css = "css",
		toml = "toml",
		yaml = "yaml",
		yml = "yaml",
		json = "json",
		jsonc = "jsonc",
		xml = "xml",
		xslt = "xml",
		sql = "sql",
		mysql = "sql",
		plsql = "sql",
		graphql = "graphql",
		gql = "graphql",
		dockerfile = "dockerfile",
		Dockerfile = "dockerfile",
		sh = "sh",
		bash = "sh",
		zsh = "zsh",
		fish = "fish",
		ps = "powershell",
		pwsh = "powershell",
		make = "make",
		cmake = "cmake",
		md = "markdown",
		markdown = "markdown",
		mdx = "mdx",
		html = "html",
		htm = "html",
		js = "javascript",
		jsx = "javascriptreact",
		ts = "typescript",
		tsx = "typescriptreact",
		rs = "rust",
		py = "python",
		pyi = "python",
		pyw = "python",
		rb = "ruby",
		erb = "eruby",
		rake = "ruby",
		gemspec = "ruby",
		go = "go",
		mod = "gomod",
		sum = "gosum",
		work = "gowork",
		tmpl = "gotmpl",
		c = "c",
		h = "c",
		cpp = "cpp",
		hpp = "cpp",
		cc = "cpp",
		cxx = "cpp",
		java = "java",
		class = "java",
		jar = "java",
	},
})

-- ============================================================
-- LANGUAGE SPECIFIC SETTINGS
-- ============================================================

-- C/C++
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "c", "cpp", "h", "hpp" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Java
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "java" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Python
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "python" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Go
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "go", "gomod", "gowork", "gotmpl" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = false
	end,
})

-- Rust
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "rust" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Ruby
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "ruby", "eruby", "rake" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Haskell
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "haskell", "lhaskell" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Elixir
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "elixir", "eex", "heex", "surface" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Zig
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "zig" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Odin
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "odin" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Nim
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "nim", "nims" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- PHP
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "php", "blade" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- C#
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "cs", "cshtml" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- F#
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "fsharp", "fs", "fsx", "fsi" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Kotlin
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "kotlin" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Swift
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "swift" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Scala
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "scala", "sbt" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Dart
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "dart" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Mojo
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "mojo" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Vala
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "vala" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Gleam
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "gleam" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Clojure
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "clojure", "cljs", "cljc", "edn" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Erlang
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "erlang" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Web (HTML/CSS/JS/TS)
vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"html",
		"css",
		"scss",
		"less",
		"javascript",
		"typescript",
		"javascriptreact",
		"typescriptreact",
		"vue",
		"svelte",
		"astro",
	},
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Markdown/MDX
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "mdx" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
	end,
})

-- JSON/YAML/TOML
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "json", "jsonc", "yaml", "toml" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- XML
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "xml", "xslt" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- SQL
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "sql", "mysql", "plsql" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Nix
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "nix" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Shell
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "sh", "bash", "zsh", "fish" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- PowerShell
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "ps1", "psm1", "psd1" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- Protocol Buffers
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "proto" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Cap'n Proto
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "capnp" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- WebAssembly
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "wasm", "wat" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Terraform/HCL
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "terraform", "hcl" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- GraphQL
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "graphql" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Prisma
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "prisma" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Docker
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "dockerfile" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = true
	end,
})

-- CMake
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "cmake" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- Make
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "make", "just" },
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.expandtab = false
	end,
})

-- HTTP/REST
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "http" },
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})

-- ============================================================
-- KEYMAPS
-- ============================================================
local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- General
keymap("n", "<leader>w", "<cmd>w<cr>", opts)
keymap("n", "<leader>q", "<cmd>q<cr>", opts)
keymap("n", "<leader>h", "<cmd>nohlsearch<cr>", opts)

-- LSP
keymap("n", "gd", vim.lsp.buf.definition, opts)
keymap("n", "gD", vim.lsp.buf.declaration, opts)
keymap("n", "gr", vim.lsp.buf.references, opts)
keymap("n", "gi", vim.lsp.buf.implementation, opts)
keymap("n", "K", vim.lsp.buf.hover, opts)
keymap("n", "<C-k>", vim.lsp.buf.signature_help, opts)
keymap("n", "<leader>rn", vim.lsp.buf.rename, opts)
keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)
keymap("n", "<leader>D", vim.lsp.buf.type_definition, opts)
keymap("n", "<leader>ds", vim.lsp.buf.document_symbol, opts)
keymap("n", "<leader>ws", vim.lsp.buf.workspace_symbol, opts)

-- Diagnostics
keymap("n", "<leader>dd", vim.diagnostic.open_float, opts)
keymap("n", "[d", vim.diagnostic.goto_prev, opts)
keymap("n", "]d", vim.diagnostic.goto_next, opts)
keymap("n", "<leader>dl", "<cmd>Trouble diagnostics toggle<cr>", opts)

-- Mason
keymap("n", "<leader>m", "<cmd>Mason<cr>", opts)

-- Treesitter
keymap("n", "<leader>ts", "<cmd>TSInstallInfo<cr>", opts)
keymap("n", "<leader>tu", "<cmd>TSUpdate<cr>", opts)

-- ============================================================
-- STATUSLINE (Minimal)
-- ============================================================
function _G.statusline()
	local mode = vim.api.nvim_get_mode().mode
	local file = vim.fn.expand("%:t")
	local ft = vim.bo.filetype
	local line = vim.fn.line(".")
	local col = vim.fn.col(".")
	local lsp = #vim.lsp.get_active_clients({ bufnr = 0 }) > 0 and "●" or "○"
	return string.format(
		" %s | %s | %s | %d:%d | LSP:%s ",
		mode:upper(),
		file ~= "" and file or "[No Name]",
		ft,
		line,
		col,
		lsp
	)
end

vim.opt.statusline = "%!v:lua.statusline()"

-- ============================================================
-- COMPLETION ICONS (Blink.cmp)
-- ============================================================
vim.api.nvim_set_hl(0, "BlinkCmpKindText", { fg = "#7aa2f7" })
vim.api.nvim_set_hl(0, "BlinkCmpKindMethod", { fg = "#bb9af7" })
vim.api.nvim_set_hl(0, "BlinkCmpKindFunction", { fg = "#bb9af7" })
vim.api.nvim_set_hl(0, "BlinkCmpKindConstructor", { fg = "#e0af68" })
vim.api.nvim_set_hl(0, "BlinkCmpKindField", { fg = "#73daca" })
vim.api.nvim_set_hl(0, "BlinkCmpKindVariable", { fg = "#f7768e" })
vim.api.nvim_set_hl(0, "BlinkCmpKindClass", { fg = "#e0af68" })
vim.api.nvim_set_hl(0, "BlinkCmpKindInterface", { fg = "#e0af68" })
vim.api.nvim_set_hl(0, "BlinkCmpKindModule", { fg = "#7aa2f7" })
vim.api.nvim_set_hl(0, "BlinkCmpKindProperty", { fg = "#73daca" })
vim.api.nvim_set_hl(0, "BlinkCmpKindUnit", { fg = "#ff9e64" })
vim.api.nvim_set_hl(0, "BlinkCmpKindValue", { fg = "#ff9e64" })
vim.api.nvim_set_hl(0, "BlinkCmpKindEnum", { fg = "#e0af68" })
vim.api.nvim_set_hl(0, "BlinkCmpKindKeyword", { fg = "#7dcfff" })
vim.api.nvim_set_hl(0, "BlinkCmpKindSnippet", { fg = "#c0caf5" })
vim.api.nvim_set_hl(0, "BlinkCmpKindColor", { fg = "#ff9e64" })
vim.api.nvim_set_hl(0, "BlinkCmpKindFile", { fg = "#7aa2f7" })
vim.api.nvim_set_hl(0, "BlinkCmpKindReference", { fg = "#7aa2f7" })
vim.api.nvim_set_hl(0, "BlinkCmpKindFolder", { fg = "#7aa2f7" })
vim.api.nvim_set_hl(0, "BlinkCmpKindEnumMember", { fg = "#ff9e64" })
vim.api.nvim_set_hl(0, "BlinkCmpKindConstant", { fg = "#ff9e64" })
vim.api.nvim_set_hl(0, "BlinkCmpKindStruct", { fg = "#e0af68" })
vim.api.nvim_set_hl(0, "BlinkCmpKindEvent", { fg = "#e0af68" })
vim.api.nvim_set_hl(0, "BlinkCmpKindOperator", { fg = "#c0caf5" })
vim.api.nvim_set_hl(0, "BlinkCmpKindTypeParameter", { fg = "#e0af68" })
