-- Plugin installation and management.
vim.pack.add({
  "https://github.com/folke/snacks.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/neovim/nvim-lspconfig",
  {
    src = "https://github.com/saghen/blink.cmp",
    version = "v1.10.2",
  },
})

require("plugins.blink")
