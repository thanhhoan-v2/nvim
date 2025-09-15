return {
  -- Add support for color highlighting
  {
    "brenoprata10/nvim-highlight-colors",
    event = "VeryLazy",
    opts = {},
    config = function()
      require("plugins.config.highlight-colors")
    end,
  },

  -- {
  --   "EvWilson/spelunk.nvim",
  --   dependencies = { "nvim-lua/plenary.nvim" },
  --   config = function()
  --     require("spelunk").setup({
  --       enable_persist = true,
  --     })
  --   end,
  -- },

  -- { "meznaric/key-analyzer.nvim", opts = {} },

  -- { "artemave/workspace-diagnostic.nvim" },

  -- {
  --   "pieces-app/plugin_neo_vim",
  --   config = function()
  --     require("pieces.config").host = "http://localhost:1000"
  --   end,
  -- },

  -- {
  --   "thanhhoann/pieces-lua", event = "VeryLazy", config = function() require("pieces.config").host = "http://localhost:1000"
  --   end,
  -- },

  -- Obsidian + Neovim
  -- {
  --   "epwalsh/obsidian.nvim",
  --   ft = "markdown", -- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
  --   version = "*", -- recommended, use latest release instead of latest commit
  --   lazy = true,
  -- },

  -- Scrolling in Neovim with ease
  -- { "karb94/neoscroll.nvim", opts = {
  --   performance_mode = false,
  -- } },

  -- Telescope + Nerd Font Icons, Symbols & Emojis
  -- {
  --   "ziontee113/icon-picker.nvim",
  --   event = "VeryLazy",
  --   config = function()
  --     require("icon-picker").setup({ disable_legacy_commands = true })
  --
  --     local opts = { noremap = true, silent = true }
  --
  --     vim.keymap.set("n", "<Leader><Leader>i", "<cmd>IconPickerNormal<cr>", opts)
  --     vim.keymap.set("n", "<Leader><Leader>y", "<cmd>IconPickerYank<cr>", opts) --> Yank the selected icon into register
  --     vim.keymap.set("i", "<C-i>", "<cmd>IconPickerInsert<cr>", opts)
  --   end,
  -- },

  -- Example Leetcode cookie for sign-in
  -- csrftoken=89FZpwos3T8mdgnNtSdIEqhneBR58SlnYXPWGmJ0au396S4JdjFXbT4SjxHCsmgA;
  -- messages=W1siX19qc29uX21lc3NhZ2UiLDAsMjUsIlN1Y2Nlc3NmdWxseSBzaWduZWQgaW4gYXMgcGR0aDQ1Ni4iXV0:1soeec:1VnRWtWKPhUWiJameGcIKjqfwk71fzQeqJk8hHAZdLI;
  -- LEETCODE_SESSION=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJfYXV0aF91c2VyX2lkIjoiNDA1MDU5MCIsIl9hdXRoX3VzZXJfYmFja2VuZCI6ImFsbGF1dGguYWNjb3VudC5hdXRoX2JhY2tlbmRzLkF1dGhlbnRpY2F0aW9uQmFja2VuZCIsIl9hdXRoX3VzZXJfaGFzaCI6ImNiOTg4ZTlkMzM2OTBhNWFlYTc2NTkzYzVjNmE3MzJmYjNmY2NmYzUwMmRkMDIzMGEzMjFjNDFkYWUxYjQyMmYiLCJpZCI6NDA1MDU5MCwiZW1haWwiOiJwZHRoNDU2QGdtYWlsLmNvbSIsInVzZXJuYW1lIjoicGR0aDQ1NiIsInVzZXJfc2x1ZyI6InBkdGg0NTYiLCJhdmF0YXIiOiJodHRwczovL2Fzc2V0cy5sZWV0Y29kZS5jb20vdXNlcnMvcGR0aDQ1Ni9hdmF0YXJfMTYxNjIyOTM3Mi5wbmciLCJyZWZyZXNoZWRfYXQiOjE3MjYxMjc2NTQsImlwIjoiMjQwMjo4MDA6NjNiNzpkNGQ2OmM5Nzg6NDk0Yjo4OTc3OjFiOTkiLCJpZGVudGl0eSI6ImZlMDY3M2YyYTQ4ZDA0N2I5MTJiMjdlMmEwYzAyZjlmIiwiZGV2aWNlX3dpdGhfaXAiOlsiYzM2NTNlMDZjMmM5MmUzNGE0MzljNGUxZTQ1ZjFlYmQiLCIyNDAyOjgwMDo2M2I3OmQ0ZDY6Yzk3ODo0OTRiOjg5Nzc6MWI5OSJdLCJzZXNzaW9uX2lkIjo3MjEyMTI1MiwiX3Nlc3Npb25fZXhwaXJ5IjoxMjA5NjAwfQ.Z7czkpHfSGzbUbGNQCP9wEpPeTW8fFQ7efS8jKbhtS0;
  -- _dd_s=rum=0&expire=1726128554997;
  {
    "kawre/leetcode.nvim",
    event = "VeryLazy",
    build = ":TSUpdate html",
    dependencies = {
      "nvim-telescope/telescope.nvim",
      "nvim-lua/plenary.nvim", -- required by telescope
      "MunifTanjim/nui.nvim",

      -- optional
      "nvim-treesitter/nvim-treesitter",
      "rcarriga/nvim-notify",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      lang = "javascript",
    },
  },

  -- {
  --   "olimorris/codecompanion.nvim",
  --   dependencies = {
  --     "nvim-lua/plenary.nvim",
  --     "nvim-treesitter/nvim-treesitter",
  --     -- The following are optional:
  --     { "MeanderingProgrammer/render-markdown.nvim", ft = { "markdown", "codecompanion" } },
  --   },
  --   config = true,
  -- },
  -- {
  --   "dzfrias/arena.nvim",
  --   event = "BufWinEnter",
  --   -- Calls `.setup()` automatically
  --   config = true,
  -- },
  -- {
  --   "Dan7h3x/LazyDo",
  --   branch = "main",
  --   keys = { -- recommended keymap for easy toggle LazyDo in normal and insert modes (arbitrary)
  --     {
  --       "<F2>",
  --       "<ESC><CMD>LazyDoToggle<CR>",
  --       mode = { "n", "i" },
  --     },
  --   },
  --   event = "VeryLazy",
  --   opts = {
  --     -- your config here
  --   },
  -- },

  {
    "xzbdmw/colorful-menu.nvim",
    config = function()
      -- You don't need to set these options.
      require("colorful-menu").setup({
        ls = {
          lua_ls = {
            -- Maybe you want to dim arguments a bit.
            arguments_hl = "@comment",
          },
          gopls = {
            -- By default, we render variable/function's type in the right most side,
            -- to make them not to crowd together with the original label.

            -- when true:
            -- foo             *Foo
            -- ast         "go/ast"

            -- when false:
            -- foo *Foo
            -- ast "go/ast"
            align_type_to_right = true,
            -- When true, label for field and variable will format like "foo: Foo"
            -- instead of go's original syntax "foo Foo".
            add_colon_before_type = false,
          },
          -- for lsp_config or typescript-tools
          ts_ls = {
            extra_info_hl = "@comment",
          },
          vtsls = {
            extra_info_hl = "@comment",
          },
          ["rust-analyzer"] = {
            -- Such as (as Iterator), (use std::io).
            extra_info_hl = "@comment",
          },
          clangd = {
            -- Such as "From <stdio.h>".
            extra_info_hl = "@comment",
          },
          roslyn = {
            extra_info_hl = "@comment",
          },
          -- The same applies to pyright/pylance
          basedpyright = {
            -- It is usually import path such as "os"
            extra_info_hl = "@comment",
          },

          -- If true, try to highlight "not supported" languages.
          fallback = true,
        },
        -- If the built-in logic fails to find a suitable highlight group,
        -- this highlight is applied to the label.
        fallback_highlight = "@variable",
        -- If provided, the plugin truncates the final displayed text to
        -- this width (measured in display cells). Any highlights that extend
        -- beyond the truncation point are ignored. When set to a float
        -- between 0 and 1, it'll be treated as percentage of the width of
        -- the window: math.floor(max_width * vim.api.nvim_win_get_width(0))
        -- Default 60.
        max_width = 60,
      })
    end,
  },
  {
    "xzbdmw/clasp.nvim",
    config = function()
      require("clasp").setup({
        pairs = { ["{"] = "}", ['"'] = '"', ["'"] = "'", ["("] = ")", ["["] = "]", ["<"] = ">" },
        -- If called from insert mode, do not return to normal mode.
        keep_insert_mode = true,
        -- consider the following go code:
        --
        -- `var s make()[]int`
        --
        -- if we want to turn it into:
        --
        -- `var s make([]int)`
        --
        -- Directly parse would produce wrong nodes, so clasp always removes the
        -- entire pair (`()` in this case) before parsing, in this case what the
        -- parser would see is `var s make[]int`, but this is still not valid
        -- grammar. For a better parse tree, we can aggressively remove all
        -- alphabetic chars before cursor, so it becomes:
        --
        -- `var s []int`
        --
        -- Now we can correctly wrap the entire `[]int`, because it is identified
        -- as a node. By default we only remove current pair(s) before parsing, in
        -- most cases this is fine, but you can set `remove_pattern = "[a-zA-Z_%-]+$"`
        -- to use a more aggressive approach if you run into problems.
        remove_pattern = nil,
      })

      -- jumping from smallest region to largest region.
      -- Press 'u' in normal mode or bind '<cmd>undo<cr>'
      -- in insert mode to undo. You can interleave undo and wrap.

      -- Initial state:
      -- func(|)vim.keymap.foo('bar')

      -- Keep pressing <c-l>:
      -- func(vim)|.keymap.foo('bar')
      -- func(vim.keymap)|.foo('bar')
      -- func(vim.keymap.foo('bar'))|

      -- Press 'u'
      -- func(vim.keymap)|.foo('bar')
      vim.keymap.set({ "n", "i" }, "<c-l>", function()
        require("clasp").wrap("next")
      end)

      -- jumping from largest region to smallest region

      -- Initial state:
      -- func(|)vim.keymap.foo('bar')

      -- Keep pressing <c-;>
      -- func(vim.keymap.foo('bar'))|
      -- func(vim.keymap)|.foo('bar')
      -- func(vim)|.keymap.foo('bar')

      -- Press 'u'
      -- func(vim.keymap)|.foo('bar')
      vim.keymap.set({ "n", "i" }, "<c-;>", function()
        require("clasp").wrap("prev")
      end)

      -- If you want to exclude nodes whose end row is not current row
      vim.keymap.set({ "n", "i" }, "<c-l>", function()
        require("clasp").wrap("next", function(nodes)
          local n = {}
          for _, node in ipairs(nodes) do
            if node.end_row == vim.api.nvim_win_get_cursor(0)[1] - 1 then
              table.insert(n, node)
            end
          end
          return n
        end)
      end)
    end,
  },
}
