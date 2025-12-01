return {
  "seblyng/roslyn.nvim",
  ---@module 'roslyn.config'
  ---@type RoslynNvimConfig
  ft = { "cs", "razor" },
  opts = {
    -- your configuration comes here; leave empty for default settings
  },
  config = function(_, opts)
    require("roslyn").setup(opts)
    
    -- Configure the LSP
    vim.lsp.config("roslyn", {})
  end,
}
