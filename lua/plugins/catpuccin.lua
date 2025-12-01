return {
	-- Option 1: Catppuccin (popular)
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("catppuccin-mocha")
		end,
	},

	-- Option 2: Tokyo Night
	-- {
	--   "folke/tokyonight.nvim",
	--   priority = 1000,
	--   config = function()
	--     vim.cmd.colorscheme("tokyonight-night")
	--   end,
	-- },

	-- Option 3: Gruvbox
	-- {
	--   "ellisonleao/gruvbox.nvim",
	--   priority = 1000,
	--   config = function()
	--     vim.cmd.colorscheme("gruvbox")
	--   end,
	-- },
}
