return {
  {
    "goolord/alpha-nvim",
    dependencies = {
      "echasnovski/mini.icons",
      "nvim-lua/plenary.nvim",
      { "MaximilianLloyd/ascii.nvim", dependencies = { "MunifTanjim/nui.nvim" } },
    },
    config = function()
      -- ascii nvim lib
      -- local ascii = require("ascii")
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")
      local local_asciis = require("plugins.config.asciis")

      -- CHANGE ASCII HERE!
      local local_ascii = local_asciis.people_3
      --

      local height = 3
      local_ascii = string.rep("\n", height) .. local_ascii .. "\n"

      local stats = require("lazy").stats()
      local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)

      -- Highlight groups
      dashboard.section.header.opts.hl = "Include"
      dashboard.section.footer.opts.hl = "Type"
      dashboard.section.buttons.opts.hl = "Keyword"

      dashboard.section.header.val = vim.split(local_ascii, "\n")
      dashboard.section.buttons.val = {
        dashboard.button("e", "  Draft", ":ene <BAR> startinsert <CR>"),
        dashboard.button("l", "⋋  Leeeeeeeet", ":Leet<CR>"),
        dashboard.button("q", "󰿅  Quit", ":qa<CR>"),
      }
      dashboard.section.footer.val = "𝕩 Loaded "
        .. stats.loaded
        .. "/"
        .. stats.count
        .. " plugins in "
        .. ms
        .. "ms 𝕩"

      alpha.setup(dashboard.opts)
    end,
  },
  {
    "rcarriga/nvim-notify",
    opts = {
      -- timeout = 1000,
      -- render = "compact",
      -- max_height = function()
      --   return math.floor(vim.o.lines * 0.75)
      -- end,
      -- max_width = function()
      --   return math.floor(vim.o.columns * 0.25)
      -- end,
      -- on_open = function(win)
      --   vim.api.nvim_win_set_config(win, { zindex = 100 })
      -- end,
    },
  },

  {
    "b0o/incline.nvim",
    event = "BufReadPre",
    keys = {
      {
        "<leader>uI",
        function()
          require("incline").toggle()
        end,
        desc = "Toggle Incline",
      },
    },
    config = function()
      require("incline").setup({
        highlight = {
          groups = {
            InclineNormal = { default = true, group = "lualine_a_normal" },
            InclineNormalNC = { default = true, group = "Comment" },
          },
        },
        window = { margin = { vertical = 0, horizontal = 1 } },
        render = function(props)
          local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
          local icon, color = require("nvim-web-devicons").get_icon_color(filename)
          return { { icon, guifg = color }, { icon and " " or "" }, { filename } }
        end,
      })
    end,
  },
}
