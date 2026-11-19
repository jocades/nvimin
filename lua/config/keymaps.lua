-- local function move(k, d)
--   return function()
--     local win = vim.api.nvim_get_current_win()
--     vim.print(k, d)
--     vim.cmd.wincmd(k)
--     if win == vim.api.nvim_get_current_win() then
--       vim.fn.system({ "wezterm", "cli", "activate-pane-direction", d })
--     end
--   end
-- end

return {
  n = {
    -- Buffers
    ["<leader>X"] = { vim.cmd.tabc, "Close tab" },
    ["<leader>y"] = { "<cmd>%y+<cr>", "Copy buffer" },
    ["<leader>v"] = { "gg0vG$", "Select buffer" },
    ["<leader>so"] = { "<cmd>w | so %<cr>", "Save and source buffer" },

    -- Windows
    ["<leader>ss"] = { vim.cmd.vsplit, "Vertical split" },
    ["<leader>sh"] = { vim.cmd.split, "Horizontal split" },
    ["<leader>z"] = { vim.cmd.close, "Close window" },
    -- ["<C-h>"] = { move("h", "Left") },
    -- ["<C-j>"] = { move("j", "Down") },
    -- ["<C-k>"] = { move("k", "Up") },
    -- ["<C-l>"] = { move("l", "Right") },

    -- Toggle
    ["<esc>"] = { jvim.toggle.hlsearch, "Toggle hlsearch" },
    ["<leader>td"] = { jvim.toggle.diagnostics, "Toggle diagnostics" },
    ["<leader>tf"] = { jvim.toggle.autoformat, "Toggle autoformat" },

    -- Centralization
    ["<C-d>"] = { "<C-d>zz" },
    ["<C-u>"] = { "<C-u>zz" },
  },

  i = {
    -- Exit insert mode
    ["jk"] = { "<ESC>", { nowait = true } },

    -- Navigate horizontally
    ["<C-h>"] = { "<Left>" },
    ["<C-l>"] = { "<Right>" },
  },

  v = {
    -- Stay in indent mode
    ["<"] = { "<gv" },
    [">"] = { ">gv" },
  },
}
