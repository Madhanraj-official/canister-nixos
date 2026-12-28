------@type vim.lsp.Config
---return {
---  cmd = {
---    "capnp-ls",
---    --, "--stdio"
---  },
---
---  filetypes = { "capnp" },
---
---  root_markers = { ".git" },
---
---  settings = {
---    capnp = {
---      diagnostics = true,
---      completion = true,
---      hover = true,
---    },
---  },
---}
---@type vim.lsp.Config
return {
  cmd = { "capnp-ls", "--stdio" },

  filetypes = { "capnp" },

  root_markers = { ".git" },

  -- 👇 THIS is the important part
  init_options = {
    capnp = {
      compilerPath = "/usr/bin/capnp", -- or full path: /usr/bin/capnp
      importPaths = {
        -- "schemas", -- example
        -- "third_party/capnp",
      },
    },
  },
}
