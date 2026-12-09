-- Set the leader key before loading other configuration.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Load core configuration.
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Load plugins.
require("plugins")
require("config.lsp")
