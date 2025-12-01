return {
	{
		"williamboman/mason.nvim",
		opts = {
			registries = {
				"github:mason-org/mason-registry",
				"github:Crashdummyy/mason-registry",
			},
		},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {
				-- Note: mason-lspconfig uses LSP server names (not Mason package names)
				"lua_ls", -- lua-language-server
				"bicep", -- bicep-lsp
				"html", -- html-lsp
				"cssls", -- css-lsp
				"eslint", -- eslint-lsp
				"ts_ls", -- typescript-language-server
				"jsonls", -- json-lsp
				"rust_analyzer", -- rust-analyzer
				-- Note: roslyn is handled separately by roslyn.nvim plugin
			},
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {
				-- mason-tool-installer uses Mason package names
				"xmlformatter",
				"csharpier",
				"prettier",
				"stylua",
				"netcoredbg",
			},
		},
	},
}
