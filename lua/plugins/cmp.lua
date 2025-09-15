return {
  {
    "saghen/blink.cmp",
    optional = true,
    dependencies = { "supermaven-nvim", "saghen/blink.compat" },
    opts = {
      sources = {
        compat = { "supermaven" },
        providers = {
          supermaven = {
            kind = "Supermaven",
            score_offset = 100,
            async = true,
          },
        },
      },
    },
  },
  -- {
  --   "saghen/blink.cmp",
  --   lazy = false, -- lazy loading handled internally
  --   -- optional: provides snippets for the snippet source
  --   dependencies = "rafamadriz/friendly-snippets",
  --
  --   -- use a release tag to download pre-built binaries
  --   version = "v0.*",
  --   -- OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
  --   -- build = 'cargo build --release',
  --   -- If you use nix, you can build from source using latest nightly rust with:
  --   -- build = 'nix run .#build-plugin',
  --
  --   ---@module 'blink.cmp'
  --   ---@type blink.cmp.Config
  --   opts = {
  --     -- 'default' for mappings similar to built-in completion
  --     -- 'super-tab' for mappings similar to vscode (tab to accept, arrow keys to navigate)
  --     -- see the "default configuration" section below for full documentation on how to define
  --     -- your own keymap. when defining your own, no keybinds will be assigned automatically.
  --     keymap = "default",
  --
  --     highlight = {
  --       -- sets the fallback highlight groups to nvim-cmp's highlight groups
  --       -- useful for when your theme doesn't support blink.cmp
  --       -- will be removed in a future release, assuming themes add support
  --       use_nvim_cmp_as_default = true,
  --     },
  --     -- set to 'mono' for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
  --     -- adjusts spacing to ensure icons are aligned
  --     nerd_font_variant = "Nerd Font Mono",
  --
  --     -- experimental auto-brackets support
  --     accept = { auto_brackets = { enabled = true } },
  --
  --     -- experimental signature help support
  --     trigger = { signature_help = { enabled = true } }
  --   },
  -- },

  -- LSP servers and clients communicate what features they support through "capabilities".
  --  By default, Neovim support a subset of the LSP specification.
  --  With blink.cmp, Neovim has *more* capabilities which must be communicated to the LSP servers.
  --  Explanation from TJ: https://youtu.be/m8C0Cq9Uv9o?t=1275
  --
  -- This can vary by config, but in-general for nvim-lspconfig:

  -- {
  --   "neovim/nvim-lspconfig",
  --   dependencies = { "saghen/blink.cmp" },
  --   config = function(_, opts)
  --     local lspconfig = require("lspconfig")
  --     for server, config in pairs(opts.servers) do
  --       config.capabilities = require("blink.cmp").get_lsp_capabilities(config.capabilities)
  --       lspconfig[server].setup(config)
  --     end
  --   end,
  -- },

  -- {
  --   "hrsh7th/nvim-cmp",
  --   event = "InsertEnter",
  --   dependencies = {
  --     "hrsh7th/cmp-emoji",
  --     "saadparwaiz1/cmp_luasnip",
  --   },
  --   opts = function(_, opts)
  --     table.insert(opts.sources, { name = "emoji" })
  --     local has_words_before = function()
  --       unpack = unpack or table.unpack
  --       local line, col = unpack(vim.api.nvim_win_get_cursor(0))
  --       return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
  --     end
  --
  --     local cmp = require("cmp")
  --
  --     opts.mapping = vim.tbl_extend("force", opts.mapping, {
  --       -- copied from https://github.com/hrsh7th/nvim-cmp/wiki/Example-mappings#luasnip
  --       ["<CR>"] = cmp.mapping(function(fallback)
  --         if cmp.visible() then
  --           if require("luasnip").expandable() then
  --             require("luasnip").expand()
  --           else
  --             cmp.confirm({
  --               select = true,
  --             })
  --           end
  --         else
  --           fallback()
  --         end
  --       end),
  --
  --       ["<Tab>"] = cmp.mapping(function(fallback)
  --         if cmp.visible() then
  --           cmp.select_next_item()
  --         elseif require("luasnip").locally_jumpable(1) then
  --           require("luasnip").jump(1)
  --         else
  --           fallback()
  --         end
  --       end, { "i", "s" }),
  --
  --       ["<S-Tab>"] = cmp.mapping(function(fallback)
  --         if cmp.visible() then
  --           cmp.select_prev_item()
  --         elseif require("luasnip").locally_jumpable(-1) then
  --           require("luasnip").jump(-1)
  --         else
  --           fallback()
  --         end
  --       end, { "i", "s" }),
  --     })
  --
  --     opts.window = {
  --       completion = {
  --         border = {
  --           { "𝞯", "WarningMsg" },
  --           { "─", "Comment" },
  --           { "╮", "Comment" },
  --           { "│", "Comment" },
  --           { "╯", "Comment" },
  --           { "─", "Comment" },
  --           { "╰", "Comment" },
  --           { "│", "Comment" },
  --         },
  --         scrollbar = false,
  --         winblend = 0,
  --       },
  --       documentation = {
  --         border = {
  --           { "󰙎", "DiagnosticHint" },
  --           { "─", "Comment" },
  --           { "╮", "Comment" },
  --           { "│", "Comment" },
  --           { "╯", "Comment" },
  --           { "─", "Comment" },
  --           { "╰", "Comment" },
  --           { "│", "Comment" },
  --         },
  --         scrollbar = true,
  --         winblend = 0,
  --       },
  --     }
  --   end,
  -- },

  -- SOURCES
  -- { "FelipeLema/cmp-async-path" },
  -- { "andersevenrud/cmp-tmux" },
}
