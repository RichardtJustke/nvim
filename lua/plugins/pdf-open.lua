return {
  {
    "nvim-lua/plenary.nvim", -- só pra garantir que já está carregado
    config = function()
      vim.api.nvim_create_autocmd("BufReadCmd", {
        pattern = "*.pdf",
        callback = function(args)
          vim.fn.jobstart({ "xdg-open", args.file }, { detach = true })
          vim.cmd("bwipeout " .. args.buf)
        end,
      })
    end,
  },
}
