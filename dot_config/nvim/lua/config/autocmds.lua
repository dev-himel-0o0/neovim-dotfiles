local autocmd = vim.api.nvim_create_autocmd

-- Highlight text briefly after yanking.
autocmd("TextYankPost", {
  desc = "Highlight yanked text",
  group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Remove trailing whitespace before saving.
autocmd("BufWritePre", {
  desc = "Remove trailing whitespace",
  group = vim.api.nvim_create_augroup("trim_whitespace", { clear = true }),
  callback = function()
    local view = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})

-- Enable Treesitter syntax highlighting.
autocmd("FileType", {
  desc = "Enable Treesitter highlighting",
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
