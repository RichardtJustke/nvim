return {
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000, -- Garante que o tema seja carregado primeiro
    config = function()
      require("onedarkpro").setup({
        options = {
          transparency = true, -- Exemplo: ativa transparência se você gostar
          cursorline = true,
        },
      })
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "onedark", -- Define como o tema principal do LazyVim
    },
  },
}
