require("conform").setup({
  formatters_by_ft = {
    -- JavaScript / TypeScript
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },

    -- Web
    json = { "prettier" },
    jsonc = { "prettier" },
    html = { "prettier" },
    css = { "prettier" },
    scss = { "prettier" },
    markdown = { "prettier" },
    yaml = { "prettier" },

    -- Other languages
    lua = { "stylua" },
    bash = { "shfmt" },
    sh = { "shfmt" },
    go = { "gofmt" },
    rust = { "rustfmt" },
    sql = { "pg_format" },
  },

  format_on_save = {
    timeout_ms = 500,
    lsp_format = "never",
  },
})
