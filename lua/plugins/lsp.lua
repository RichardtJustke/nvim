return {
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "gopls", -- Go LSP
        "goimports",
        "gofumpt",
        "yaml-language-server",
        "dockerfile-language-server", -- Dockerfile LSP
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {},
        yamlls = {
          settings = {
            yaml = {
              schemaStore = { enable = true },
              format = { enable = true },
            },
          },
        },
        dockerls = {},
      },
    },
  },
}
