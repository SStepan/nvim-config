return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300  -- Show which-key popup after 300ms
  end,
  opts = {
    icons = {
      mappings = true,
    },
    -- Define groups for better organization
    spec = {
      { "<leader>f", group = "find" },
      { "<leader>c", group = "code" },
      { "<leader>d", group = "diagnostics" },
      { "<leader>g", group = "git" },
      { "<leader>h", group = "hunk" },
      { "<leader>r", group = "rename" },
      { "<leader>s", group = "search" },
      { "<leader>t", group = "toggle" },
      { "<leader>x", group = "trouble" },
      { "[", group = "prev" },
      { "]", group = "next" },
      { "g", group = "goto" },
      { "z", group = "fold" },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps",
    },
  },
}
