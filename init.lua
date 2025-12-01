-- ~/.config/nvim/init.lua

-- Define the Leader key (e.g., <Space>)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load lazy.nvim and your configuration
require("config.lazy")
require("config.options")
-- ... rest of your init.lua
