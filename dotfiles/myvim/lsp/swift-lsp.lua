---@brief
---
--- https://github.com/apple/sourcekit-lsp
---
--- `sourcekit-lsp` is the official language server for Swift and related
--- languages (Objective-C / Objective-C++).
---
--- Install (Linux):
---
--- Arch Linux:
--- ```sh
--- sudo pacman -S swift-lldb
--- ```
---
--- Other distros:
--- Install Swift from https://swift.org/download/
---
--- Supports SwiftPM and Xcode projects on Linux.

---@type vim.lsp.Config
return {
  cmd = { "sourcekit-lsp" },

  filetypes = {
    "swift",
    "objective-c",
    "objective-cpp",
  },

  root_markers = {
    -- Swift Package Manager
    "Package.swift",

    -- Xcode projects (generated / cross-platform)
    "*.xcodeproj",
    "*.xcworkspace",
    "xtool.yml",
    -- Fallback
    ".git",
    ".swiftformat",
    ".swiftformatignore",
  },
}
