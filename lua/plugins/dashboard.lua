return {
  "goolord/alpha-nvim",
  event = "VimEnter",
  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    -- Header
    dashboard.section.header.val = {
      "███╗   ███╗ █████╗ ██╗  ██╗███████╗",
      "████╗ ████║██╔══██╗██║ ██╔╝██╔════╝",
      "██╔████╔██║███████║█████╔╝ █████╗  ",
      "██║╚██╔╝██║██╔══██║██╔═██╗ ██╔══╝  ",
      "██║ ╚═╝ ██║██║  ██║██║  ██╗███████╗",
      "╚═╝     ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝",
      "",
      " ██████╗ ██████╗  ██████╗ ██╗      ",
      "██╔════╝██╔═══██╗██╔═══██╗██║      ",
      "██║     ██║   ██║██║   ██║██║      ",
      "██║     ██║   ██║██║   ██║██║      ",
      "╚██████╗╚██████╔╝╚██████╔╝███████╗ ",
      " ╚═════╝ ╚═════╝  ╚═════╝ ╚══════╝ ",
      "",
      "███████╗████████╗██╗   ██╗███████╗███████╗",
      "██╔════╝╚══██╔══╝██║   ██║██╔════╝██╔════╝",
      "███████╗   ██║   ██║   ██║█████╗  █████╗  ",
      "╚════██║   ██║   ██║   ██║██╔══╝  ██╔══╝  ",
      "███████║   ██║   ╚██████╔╝██║     ██║     ",
      "╚══════╝   ╚═╝    ╚═════╝ ╚═╝     ╚═╝     ",
    }
    dashboard.section.header.opts = {
      position = "center",
      hl = "AlphaHeader",
    }

    -- Arquivos recentes
    local mru = {
      type = "group",
      val = function()
        local items = {}
        local files = vim.v.oldfiles or {}
        local count = 0
        for _, file in ipairs(files) do
          if count >= 5 then
            break
          end
          if vim.fn.filereadable(file) == 1 then
            local short = vim.fn.fnamemodify(file, ":~:.")
            local key = tostring(count + 1)
            table.insert(items, {
              type = "button",
              val = "  " .. key .. "  " .. short,
              on_press = function()
                vim.cmd("e " .. file)
              end,
              opts = {
                position = "center",
                shortcut = key,
                cursor = 3,
                width = 50,
                align_shortcut = "right",
                hl = "AlphaButtons",
                hl_shortcut = "AlphaShortcut",
                keymap = { "n", key, ":e " .. file .. "<CR>", { noremap = true, silent = true } },
              },
            })
            count = count + 1
          end
        end
        return items
      end,
      opts = { position = "center" },
    }

    -- Botões principais
    dashboard.section.buttons.val = {
      dashboard.button("f", "󰍉  Buscar arquivo", ":Telescope find_files<CR>"),
      dashboard.button("g", "󰱼  Buscar texto", ":Telescope live_grep<CR>"),
      dashboard.button("n", "  Novo arquivo", ":ene <BAR> startinsert<CR>"),
      dashboard.button("r", "  Recentes", ":Telescope oldfiles<CR>"),
      dashboard.button("c", "  Configurações", ":e ~/.config/nvim/<CR>"),
      dashboard.button("q", "󰅚  Sair", ":qa<CR>"),
    }
    dashboard.section.buttons.opts = {
      position = "center",
      hl = "AlphaButtons",
    }

    -- Footer dinâmico
    dashboard.section.footer.val = function()
      local datetime = os.date("  %d/%m/%Y   %H:%M")
      local version = vim.version()
      local nvim_version = "  v" .. version.major .. "." .. version.minor .. "." .. version.patch
      return { datetime .. "   " .. nvim_version }
    end
    dashboard.section.footer.opts = {
      position = "center",
      hl = "AlphaFooter",
    }

    -- Highlights
    vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#7aa2f7", bold = true })
    vim.api.nvim_set_hl(0, "AlphaButtons", { fg = "#cba6f7" })
    vim.api.nvim_set_hl(0, "AlphaShortcut", { fg = "#f38ba8", bold = true })
    vim.api.nvim_set_hl(0, "AlphaFooter", { fg = "#6c7086", italic = true })

    -- Layout
    dashboard.opts.layout = {
      { type = "padding", val = 3 },
      dashboard.section.header,
      { type = "padding", val = 2 },
      {
        type = "text",
        val = "─────────────  Arquivos recentes  ─────────────",
        opts = { position = "center", hl = "AlphaFooter" },
      },
      { type = "padding", val = 1 },
      mru,
      { type = "padding", val = 2 },
      {
        type = "text",
        val = "──────────────────────────────────────────────",
        opts = { position = "center", hl = "AlphaFooter" },
      },
      { type = "padding", val = 1 },
      dashboard.section.buttons,
      { type = "padding", val = 1 },
      dashboard.section.footer,
    }

    alpha.setup(dashboard.opts)
  end,
}
