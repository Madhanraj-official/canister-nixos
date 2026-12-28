---@type vim.lsp.Config
return {
  cmd = { "kulala-ls" },

  filetypes = { "http", "rest" },

  root_markers = { ".git" },

  settings = {
    kulala = {
      diagnostics = true,
      completion = true,
      hover = true,

      -- optional: environment support
      env = {
        files = {
          ".env",
          ".env.local",
        },
      },

      -- -- optional: request variables
      -- variables = {
      --   base_url = "http://localhost:8080",
      -- },

      -- optional: timeout (ms)
      timeout = 5000,
    },
  },
}
