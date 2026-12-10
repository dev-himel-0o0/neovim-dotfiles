local keymap = vim.keymap.set

-- General
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })
keymap("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
keymap("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit window" })

-- Better navigation
keymap("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
keymap("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })
keymap("n", "n", "nzzzv", { desc = "Next search result and center" })
keymap("n", "N", "Nzzzv", { desc = "Previous search result and center" })

-- Window navigation
keymap("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- LSP navigation
keymap("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition" })
keymap("n", "K", vim.lsp.buf.hover, { desc = "Hover Documentation" })

-- Window management
keymap("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "Split window vertically" })
keymap("n", "<leader>sh", "<cmd>split<CR>", { desc = "Split window horizontally" })
keymap("n", "<leader>se", "<C-w>=", { desc = "Make splits equal" })
keymap("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

-- Move selected lines
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep cursor centered when joining lines
keymap("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })

-- Snacks navigation
keymap("n", "<leader>ff", function()
  Snacks.picker.files()
end, { desc = "Find Files" })

keymap("n", "<leader>fg", function()
  Snacks.picker.git_files()
end, { desc = "Find Git Files" })

keymap("n", "<leader>/", function()
  Snacks.picker.grep()
end, { desc = "Search Project" })

keymap("n", "<leader>fb", function()
  Snacks.picker.buffers()
end, { desc = "Find Buffers" })

keymap("n", "<leader>fr", function()
  Snacks.picker.recent()
end, { desc = "Recent Files" })

keymap("n", "<leader>e", function()
  Snacks.explorer.open()
end, { desc = "File Explorer" })
