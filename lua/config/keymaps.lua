-- Mappings Helpers
local key = vim.keymap.set
-- stylua: ignore
vim.keymap.set = function(mode, lhs, rhs, opts) opts = opts or {} opts.silent = opts.silent ~= false return key(mode, lhs, rhs, opts) end
-- stylua: ignore
local leader = function(key) return "<leader>" .. key end
-- stylua: ignore
local cmd = function(cmd) return "<Cmd>" .. cmd .. "<CR>" end
-- stylua: ignore
local ctrl = function(key) return "<C-" .. key .. ">" end

-- Basic keymaps
-- key("i", ctrl("h"), "<Left>")
-- key("i", ctrl("j"), "<Down>")
-- key("i", ctrl("k"), "<Up>")
-- key("i", ctrl("l"), "<Right>")

-- Replace neo-scroll
key("n", "<C-k>", "10k")
key("n", "<C-j>", "10j")
key("n", "<C-l>", "10l")
key("n", "<C-h>", "10h")

-- Select all
key("n", leader("a"), "gg<S-v>G")

-- Split window
key("n", "ss", ":split<Return>")
key("n", "sv", ":vsplit<Return>")

-- quick quit
key("n", leader("q"), ":q!<CR>")

-- quick save
key("n", "z", _G.custom_notify("<cmd>w<cr>", "  ", "info", "File status", "500", "   ", "compact"))

-- quick format & save
key("n", "zf", "<cmd>Format<cr><cmd>:w<cr>")

-- esc & saves ! simple !
key("i", "<esc>", "<esc>:w<cr>")

-- move line up/down
key("v", "J", ":m '>+1<cr>gv=gv")
key("v", "K", ":m '<-2<cr>gv=gv")

-- lsp code action
key("n", "ca", "<cmd>lua vim.lsp.buf.code_action()<cr>")

key("n", leader("Q"), [[:let @a = input("Edit macro:", @a)<CR>]])

-- tmux
-- key(
--   "n",
--   "<leader>m",
--   "<CMD>!tmux display-popup -w 130 -h 40 -E 'env TERM=wezterm nvim /Users/thanhhoann/core_machine/desktop/obsidian/TODOs.md'<CR>"
-- )

key("n", "K", cmd("lua vim.lsp.buf.hover()"))

-------------
-- PLUGINS --
-------------

key("n", "fg", function()
  local frecency = require("telescope").extensions.frecency
  require("telescope.builtin").live_grep({
    search_dirs = frecency.query({}),
  })
end, { desc = "Live Grep Frecency" })
------- yank history
---key({ "n", "i" }, "zp", "<cmd>YankyRingHistory<cr>")

-- neogit https://github.com/NeogitOrg/neogit
key("n", "<leader>gg", ":Neogit<CR>")

-- nvim-spectre https://github.com/nvim-pack/nvim-spectre
key("n", "<leader>sw", '<cmd>lua require("spectre").open_visual({select_word=true})<CR>', {
  desc = "Search current word",
})
key("v", "<leader>sw", '<esc><cmd>lua require("spectre").open_visual()<CR>', {
  desc = "Search current word",
})
key("n", "<leader>sp", '<cmd>lua require("spectre").open_file_search({select_word=true})<CR>', {
  desc = "Search on current file",
})

-- nvim-rip-substiture https://github.com/chrisgrieser/nvim-rip-substitute
key({ "n", "x" }, "<leader>fs", function()
  require("rip-substitute").sub()
end)

-- copilot-chat
key("n", "<leader>cz", function()
  local input = vim.fn.input(" Nextjs 14 App router Expert ")
  local prompt = "You are an expert in Nextjs 14 App Router. " .. input
  if input ~= "" then
    require("CopilotChat").ask(prompt)
  end
end)
key("n", "<leader>as", "<CMD>CopilotChatStop<CR>")
key("n", "<leader>ag", "<CMD>CopilotChatCommitStaged<CR>")
key("n", "<leader>af", cmd("CopilotChatFixDiagnostic"))

-- oil
key("n", "-", "<CMD>Oil --float<CR>")

-- Telescope zoxide
key("n", "zi", "<CMD>Telescope zoxide list<CR>")

-- spider-web
key("n", "cw", "c<cmd>lua require('spider').motion('e')<CR>")
key("i", "<C-f>", "<Esc>l<cmd>lua require('spider').motion('w')<CR>i")
key("i", "<C-b>", "<Esc><cmd>lua require('spider').motion('b')<CR>i")

-- aerial.nvim
key("n", "cn", "<CMD>AerialToggle<CR>")

-- IconPicker
key({ "n", "i" }, "zc", "<CMD>IconPickerInsert<CR>")

-- Leetcode
vim.api.nvim_create_autocmd("FileType", {
  pattern = "javascript",
  callback = function()
    key("n", leader("r"), cmd("Leet run"))
    key("n", leader("s"), cmd("Leet submit"))
    key("n", leader("c"), cmd("Leet console"))
  end,
})

-- arena.nvim
key("n", "<leader><Tab>", "<CMD>ArenaToggle<CR>")
