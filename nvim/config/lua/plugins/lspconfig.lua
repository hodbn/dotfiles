return {
  "neovim/nvim-lspconfig",
  opts = {
    -- hodbn: disable inlay hints by default
    inlay_hints = { enabled = false },
    -- hodbn: add support for cva/cn/cx
    -- hodbn: required because of https://github.com/LazyVim/LazyVim/discussions/3054
    servers = {
      tailwindcss = {
        settings = {
          tailwindCSS = {
            experimental = {
              classRegex = {
                { "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
                { "cx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
                { "cn\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
                { "([a-zA-Z0-9\\-:]+)" },
              },
            },
          },
        },
      },
      golangci_lint_ls = {
        root_dir = function(fname)
          local util = require("lspconfig.util")
          return util.root_pattern("go.mod", ".git")(fname)
        end,
      },
    },
  },
}
