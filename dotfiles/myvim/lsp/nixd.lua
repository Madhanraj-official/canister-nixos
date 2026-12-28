-- ~/.config/nvim/lsp/nixd.lua

---@type vim.lsp.Config
return {
	cmd = { "nixd" },

	filetypes = { "nix" },

	root_markers = {
		"flake.nix",
		"default.nix",
		".git",
	},

	settings = {
		nixd = {
			nixpkgs = {
				expr = "import <nixpkgs> { }",
			},

			formatting = {
				command = { "nixfmt" },
			},
			diagnostic = {
				suppress = {
					"sema-extra-with",
				},
			},
		},
	},
}
