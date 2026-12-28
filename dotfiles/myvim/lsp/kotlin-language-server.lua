------@type vim.lsp.Config
---return {
---  filetypes = { "kotlin" },
---  cmd = { "kotlin-lsp", "--stdio" },
---  root_markers = {
---    "settings.gradle",
---    "settings.gradle.kts",
---    "pom.xml",
---    "build.gradle",
---    "build.gradle.kts",
---    "workspace.json",
---  },
---  settings = {
---    kotlin = {
---      compiler = {
---        jvmTarget = "17",
---        classpath = { "~/Android/Sdk/platforms/android-36/android.jar" },
---      },
---    },
---  },
---}
---@brief
---
--- Kotlin Language Server (fwcd)
--- https://github.com/fwcd/kotlin-language-server
---

local util = require("lspconfig.util")

local root_files = {
  "settings.gradle",
  "settings.gradle.kts",
  "build.gradle",
  "build.gradle.kts",
  "pom.xml",
  "gradlew",
  ".git",
}

return {
  filetypes = { "kotlin" },

  root_dir = function(fname)
    return util.root_pattern(unpack(root_files))(fname) or util.find_git_ancestor(fname)
  end,

  cmd = {
    "kotlin-language-server",
    "-Xmx2G", -- increase memory (important for large projects)
  },

  cmd_env = {
    JAVA_HOME = os.getenv("JAVA_HOME"),
    ANDROID_HOME = os.getenv("ANDROID_HOME"),
    ANDROID_SDK_ROOT = os.getenv("ANDROID_SDK_ROOT"),
  },

  init_options = {
    storagePath = vim.fn.stdpath("cache") .. "/kotlin-lsp",
  },

  on_attach = function(client, bufnr)
    -- Keymaps
    local opts = { buffer = bufnr }

    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

    -- ⚠️ Reduce annoying false errors (Android projects)
    vim.diagnostic.config({
      virtual_text = true,
      underline = false,
    })
  end,
}
