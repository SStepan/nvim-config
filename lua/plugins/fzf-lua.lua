return {
	"ibhagwan/fzf-lua",
	lazy = false,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("fzf-lua").setup({
			fzf_colors = true,
			fzf_opts = {
				["--no-scrollbar"] = false,
				["--cycle"] = true,
				["--ansi"] = true,
				["--height"] = "100%",
				["--highlight-line"] = true,
			},
			winopts = {
				height = 0.90,
				width = 0.80,
				preview = {
					layout = "vertical",
				},
			},
			defaults = {
				formatter = "path.dirname_first",
			},
			keymap = {
				fzf = {
					["ctrl-k"] = "up",
					["ctrl-j"] = "down",
					["ctrl-b"] = "preview-page-up",
					["ctrl-f"] = "preview-page-down",
					["ctrl-u"] = "half-page-up",
					["ctrl-d"] = "half-page-down",
					["ctrl-c"] = "abort",
				},
			},
		})
	end,
	keys = {
		-- CURRENT DIRECTORY (respects :cd and Oil's ` command)
		{
			"<leader>ff",
			function()
				require("fzf-lua").files({ cwd = vim.fn.getcwd() })
			end,
			desc = "Find files (cwd)",
		},
		{
			"<leader>fg",
			function()
				require("fzf-lua").live_grep({ cwd = vim.fn.getcwd() })
			end,
			desc = "Live grep (cwd)",
		},
		{
			"<leader>fp",
			function()
				require("fzf-lua").grep({ cwd = vim.fn.getcwd() })
			end,
			desc = "Fuzzy grep (cwd)",
		},

		-- PROJECT ROOT (git root)
		{
			"<leader>fF",
			function()
				local function get_git_root()
					local dot_git_path = vim.fn.finddir(".git", ".;")
					if dot_git_path ~= "" then
						return vim.fn.fnamemodify(dot_git_path, ":h")
					end
					return vim.fn.getcwd()
				end
				require("fzf-lua").files({ cwd = get_git_root() })
			end,
			desc = "Find files (project root)",
		},
		{
			"<leader>fG",
			function()
				local function get_git_root()
					local dot_git_path = vim.fn.finddir(".git", ".;")
					if dot_git_path ~= "" then
						return vim.fn.fnamemodify(dot_git_path, ":h")
					end
					return vim.fn.getcwd()
				end
				require("fzf-lua").live_grep({ cwd = get_git_root() })
			end,
			desc = "Live grep (project root)",
		},

		-- Utility
		{
			"<leader>pwd",
			function()
				print("CWD: " .. vim.fn.getcwd())
			end,
			desc = "Print working directory",
		},

		-- Rest of your original keybindings
		{
			"<leader>fc",
			function()
				require("fzf-lua").lgrep_curbuf()
			end,
			desc = "Grep current buffer",
		},
		{
			"<leader>fr",
			function()
				require("fzf-lua").resume()
			end,
			desc = "Resume search",
		},
		{
			"<leader>fb",
			function()
				require("fzf-lua").buffers()
			end,
			desc = "Find buffers",
		},
		{
			"<leader>fw",
			function()
				require("fzf-lua").grep_cword()
			end,
			desc = "Find current word",
		},
		{
			"<leader>fW",
			function()
				require("fzf-lua").grep_cWORD()
			end,
			desc = "Find current WORD",
		},
		{
			"<leader>fd",
			function()
				require("fzf-lua").diagnostics_document()
			end,
			desc = "Find diagnostics",
		},
		{
			"<leader>fo",
			function()
				require("fzf-lua").oldfiles()
			end,
			desc = "Find old files",
		},
		{
			"<leader>fa",
			function()
				require("fzf-lua").autocmds()
			end,
			desc = "Find autocommands",
		},
		{
			"<leader>fh",
			function()
				require("fzf-lua").help_tags()
			end,
			desc = "Find help",
		},
		{
			"<leader>fk",
			function()
				require("fzf-lua").keymaps()
			end,
			desc = "Find keymaps",
		},
		-- Git
		{
			"<leader>gs",
			function()
				require("fzf-lua").git_status()
			end,
			desc = "Git status",
		},
		{
			"<leader>gc",
			function()
				require("fzf-lua").git_commits()
			end,
			desc = "Git commits",
		},
		{
			"<leader>gbl",
			function()
				require("fzf-lua").git_bcommits()
			end,
			desc = "Git buffer commits",
		},
		{
			"<leader>gbr",
			function()
				require("fzf-lua").git_branches()
			end,
			desc = "Git branches",
		},
		-- Config
		{
			"<leader>fig",
			function()
				require("fzf-lua").files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "Find in config",
		},
	},
}
