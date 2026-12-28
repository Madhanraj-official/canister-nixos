return {
	-- ───────────────────────────────────────────────
	-- LANGUAGE SPECIFIC PLUGINS
	-- ───────────────────────────────────────────────

	-- 🦀 RUST
	{
		"mrcjkb/rustaceanvim",
		version = "^5",
		ft = { "rust" },
		lazy = false,
	},

	-- 🐹 GO
	{
		"ray-x/go.nvim",
		dependencies = { "ray-x/guihua.lua" },
		ft = { "go", "gomod", "gowork", "gotmpl" },
		config = function()
			require("go").setup({
				lsp_cfg = false,
				lsp_gofumpt = false,
				lsp_keymaps = false,
				lsp_codelens = false,
				lsp_inlay_hints = { enable = true },
			})
		end,
	},

	-- ☕ JAVA / SPRING BOOT
	{
		"mfussenegger/nvim-jdtls",
		ft = { "java" },
	},
	{
		"JavaHello/spring-boot.nvim",
		ft = { "java" },
		dependencies = { "mfussenegger/nvim-jdtls" },
	},

	-- 🐍 PYTHON
	{
		"AckslD/swenv.nvim",
		ft = { "python" },
		config = function()
			require("swenv").setup({
				post_set_venv = function()
					vim.cmd("LspRestart")
				end,
			})
		end,
	},

	-- ⚡ ZIG
	{
		"ziglang/zig.vim",
		ft = { "zig" },
		config = function()
			vim.g.zig_fmt_autosave = 0
		end,
	},

	-- 🔷 ODIN
	{
		"Tetralux/odin.vim",
		ft = { "odin" },
	},

	-- 🔶 NIM
	{
		"alaviss/nim.nvim",
		ft = { "nim" },
	},

	-- 🔴 RUBY
	{
		"vim-ruby/vim-ruby",
		ft = { "ruby", "eruby", "rake" },
	},
	{
		"tpope/vim-rails",
		ft = { "ruby", "eruby", "rake" },
	},

	-- 🔵 HASKELL
	{
		"mrcjkb/haskell-tools.nvim",
		version = "^4",
		ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
		dependencies = { "nvim-lua/plenary.nvim" },
	},

	-- 🟣 ELIXIR / ERLANG
	{
		"elixir-tools/elixir-tools.nvim",
		version = "~> 0.15",
		ft = { "elixir", "eex", "heex", "surface" },
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("elixir").setup()
		end,
	},

	-- 🟢 GLEAM
	{
		"gleam-lang/gleam.vim",
		ft = { "gleam" },
	},

	-- 🟤 CLOJURE
	{
		"Olical/conjure",
		ft = { "clojure", "fennel", "janet", "hy" },
	},

	-- 🟡 SCALA
	{
		"scalameta/nvim-metals",
		ft = { "scala", "sbt" },
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local metals_config = require("metals").bare_config()
			metals_config.capabilities = require("blink.cmp").get_lsp_capabilities()
			metals_config.on_attach = function(client, bufnr)
				vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr })
			end
			require("metals").initialize_or_attach(metals_config)
		end,
	},

	-- 🔷 KOTLIN
	{
		"udalov/kotlin-vim",
		ft = { "kotlin" },
	},

	-- 🍎 SWIFT
	{
		"keith/swift.vim",
		ft = { "swift" },
	},

	-- 🟠 PHP
	{
		"noahfrederick/vim-laravel",
		ft = { "php", "blade" },
	},

	-- 🔵 C# / .NET
	{
		"iabdelkareem/csharp.nvim",
		ft = { "cs", "cshtml", "csproj", "sln" },
		dependencies = { "Tastyep/structlog.nvim" },
		config = function()
			require("csharp").setup()
		end,
	},

	-- 🟢 MOJO
	{
		"igorgue/mojo.vim",
		ft = { "mojo" },
	},

	-- 🟡 VALA
	{
		"arrufat/vala.vim",
		ft = { "vala" },
	},

	-- ───────────────────────────────────────────────
	-- WEB FRAMEWORK SPECIFIC PLUGINS
	-- ───────────────────────────────────────────────

	-- ⚛️ REACT / JSX / TSX
	{
		"MaxMEllon/vim-jsx-pretty",
		ft = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
	},

	-- 🟢 VUE
	{
		"posva/vim-vue",
		ft = { "vue" },
	},

	-- 🟠 SVELTE
	{
		"evanleck/vim-svelte",
		ft = { "svelte" },
	},

	-- 🌑 ASTRO
	{
		"wuelnerdotexe/vim-astro",
		ft = { "astro" },
	},

	-- 🅰️ ANGULAR
	{
		"softoika/ngswitcher.vim",
		ft = { "typescript", "html" },
	},

	-- ───────────────────────────────────────────────
	-- CSS / STYLING FRAMEWORKS
	-- ───────────────────────────────────────────────

	-- -- 🎨 TAILWIND CSS
	-- {
	-- 	"roobert/tailwindcss-colors.nvim",
	-- 	ft = { "html", "css", "scss", "javascript", "typescript", "jsx", "tsx", "vue", "svelte", "astro" },
	-- 	config = function()
	-- 		require("tailwindcss-colors").setup()
	-- 	end,
	-- },

	-- 🎨 SCSS / LESS
	{
		"cakebaker/scss-syntax.vim",
		ft = { "scss", "sass" },
	},

	-- ───────────────────────────────────────────────
	-- MARKUP / CONFIG / DATA FORMATS
	-- ───────────────────────────────────────────────

	-- 📝 MARKDOWN / MDX
	{
		"ixru/nvim-markdown",
		ft = { "markdown", "mdx" },
		config = function()
			vim.g.vim_markdown_folding_disabled = 1
			vim.g.vim_markdown_conceal = 0
		end,
	},

	-- 📋 TOML
	{
		"cespare/vim-toml",
		ft = { "toml" },
	},

	-- 🗂️ JSON
	{
		"b0o/SchemaStore.nvim",
		ft = { "json", "jsonc" },
	},

	-- 🗃️ YAML
	{
		"cuducos/yaml.nvim",
		ft = { "yaml" },
		dependencies = { "nvim-treesitter/nvim-treesitter" },
	},

	-- 🗄️ SQL
	{
		"tpope/vim-dadbod",
		ft = { "sql", "mysql", "plsql" },
		dependencies = {
			"kristijanhusak/vim-dadbod-ui",
			"kristijanhusak/vim-dadbod-completion",
		},
	},

	-- 🗂️ XML
	{
		"othree/xml.vim",
		ft = { "xml", "xslt" },
	},

	-- ───────────────────────────────────────────────
	-- BUILD SYSTEMS / TOOLS
	-- ───────────────────────────────────────────────

	-- 🔨 CMAKE
	{
		"cdelledonne/vim-cmake",
		ft = { "cmake", "cpp", "c" },
	},

	-- 📦 MAKE
	-- {
	-- 	"vmchale/just-vim",
	-- 	ft = { "just" },
	-- },

	-- ───────────────────────────────────────────────
	-- PROTOCOL / SERIALIZATION
	-- ───────────────────────────────────────────────

	-- 📡 PROTOCOL BUFFERS
	-- {
	-- 	"amadeus/vim-protobuf",
	-- 	ft = { "proto" },
	-- },
	--
	-- 📡 CAP'N PROTO
	{
		"cstrahan/vim-capnp",
		ft = { "capnp" },
	},

	-- ───────────────────────────────────────────────
	-- NIX
	-- ───────────────────────────────────────────────
	{
		"LnL7/vim-nix",
		ft = { "nix" },
	},

	-- ───────────────────────────────────────────────
	-- WEBASSEMBLY
	-- ───────────────────────────────────────────────
	{
		"rhysd/vim-wasm",
		ft = { "wasm", "wat" },
	},

	-- ───────────────────────────────────────────────
	-- DOCKER / DEVCONTAINERS
	-- ───────────────────────────────────────────────
	{
		"ekalinin/Dockerfile.vim",
		ft = { "dockerfile" },
	},

	-- ───────────────────────────────────────────────
	-- GRAPHQL
	-- ───────────────────────────────────────────────
	{
		"jparise/vim-graphql",
		ft = { "graphql", "javascript", "typescript", "jsx", "tsx" },
	},

	-- ───────────────────────────────────────────────
	-- PRISMA
	-- ───────────────────────────────────────────────
	{
		"prisma/vim-prisma",
		ft = { "prisma" },
	},

	-- ───────────────────────────────────────────────
	-- TERRAFORM / HCL
	-- ───────────────────────────────────────────────
	{
		"hashivim/vim-terraform",
		ft = { "terraform", "hcl" },
		config = function()
			vim.g.terraform_fmt_on_save = 0
		end,
	},

	-- ───────────────────────────────────────────────
	-- REST / HTTP
	-- ───────────────────────────────────────────────
--	{
--		"rest-nvim/rest.nvim",
--		ft = { "http" },
--		dependencies = { "nvim-lua/plenary.nvim" },
--		config = function()
--			require("rest-nvim").setup()
--		end,
--	},

	-- ───────────────────────────────────────────────
	-- SPRING BOOT (Java)
	-- ───────────────────────────────────────────────
	{
		"JavaHello/spring-boot.nvim",
		ft = { "java" },
		dependencies = { "mfussenegger/nvim-jdtls" },
	},

	-- ───────────────────────────────────────────────
	-- ANDROID
	-- ───────────────────────────────────────────────
	{
		"hsanson/vim-android",
		ft = { "java", "kotlin", "xml" },
	},

	-- ───────────────────────────────────────────────
	-- XCODE / APPLE DEVELOPMENT
	-- ───────────────────────────────────────────────
	{
		"wojciech-kulik/xcodebuild.nvim",
		ft = { "swift", "objc", "objcpp" },
		dependencies = { "nvim-telescope/telescope.nvim" },
		config = function()
			require("xcodebuild").setup()
		end,
	},

	-- ───────────────────────────────────────────────
	-- .NET / C# / F#
	-- ───────────────────────────────────────────────
	{
		"adelarsq/neofsharp.vim",
		ft = { "fsharp", "fs", "fsx", "fsi" },
	},

	-- ───────────────────────────────────────────────
	-- DART / FLUTTER
	-- ───────────────────────────────────────────────
	{
		"dart-lang/dart-vim-plugin",
		ft = { "dart" },
	},
	{
		"thosakwe/vim-flutter",
		ft = { "dart" },
	},

	-- ───────────────────────────────────────────────
	-- POWERSHELL
	-- ───────────────────────────────────────────────
	{
		"PProvost/vim-ps1",
		ft = { "ps1", "psm1", "psd1" },
	},

	-- ───────────────────────────────────────────────
	-- BASH / SHELL
	-- ───────────────────────────────────────────────
	{
		"arzg/vim-sh",
		ft = { "sh", "bash", "zsh", "fish" },
	},

	-- ───────────────────────────────────────────────
	-- REGEX
	-- ───────────────────────────────────────────────
	-- {
	-- 	"tomiis4/Regex.nvim",
	-- 	ft = { "regex" },
	-- },
}
