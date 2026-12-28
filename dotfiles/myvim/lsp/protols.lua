------@type vim.lsp.Config
return {
  cmd = {
    "protols",
    "--include-paths=/usr/include/google/protobuf,/usr/include,"
      .. vim.fn.getcwd()
      .. "/proto,"
      .. vim.fn.getcwd()
      .. ","
      .. vim.fn.expand("%:p:h"),
  },
  filetypes = { "proto" },
  root_markers = { ".git" },
  settings = {
    ["additional-proto-dirs"] = {
      "/usr/include", -- system protobufs
    },

    proto = {
      includePaths = {
        "/usr/include", -- system protobufs
        vim.fn.getcwd(),
        vim.fn.getcwd() .. "/proto",
        vim.fn.getcwd() .. "/src",
        vim.fn.expand("%:p:h"),
        -- project proto files
        -- Optional: path to vendored protos
        -- "/path/to/workspace/third_party/protobuf/src",
      },
    },
  },
}
