return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"hrsh7th/cmp-nvim-lsp", -- Add this for completion capabilities
	},
	config = function()
		-- 1. Import required modules
		local lspconfig = require("lspconfig")
		local mason_lspconfig = require("mason-lspconfig")

		-- 2. Get completion capabilities from nvim-cmp
		local capabilities = vim.lsp.protocol.make_client_capabilities()
		-- Check if cmp_nvim_lsp is available and merge capabilities
		local cmp_nvim_lsp_ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
		if cmp_nvim_lsp_ok then
			capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
		end

		-- 3. Define the servers you want to install and setup
		local ensure_installed = {
			"lua_ls",
			"html",
			"cssls",
			"eslint",
			"ts_ls", -- This is correct for newer versions
			"jsonls",
			"rust_analyzer",
			"bicep",
		}

		-- 4. Setup mason-lspconfig
		mason_lspconfig.setup({
			ensure_installed = ensure_installed,

			handlers = {
				-- Default handler for all servers
				function(server_name)
					lspconfig[server_name].setup({
						capabilities = capabilities,
					})
				end,

				-- Custom handler for lua_ls (optional but recommended)
				["lua_ls"] = function()
					lspconfig.lua_ls.setup({
						capabilities = capabilities,
						settings = {
							Lua = {
								diagnostics = {
									globals = { "vim" },
								},
							},
						},
					})
				end,
			},
		})

		-- 5. LSP keymaps
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
			callback = function(ev)
				local opts = { buffer = ev.buf }
				vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
				vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
				-- vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
				-- vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
				-- vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
				-- Diagnostic keymaps
				vim.keymap.set("n", "[d", function()
					vim.diagnostic.jump({ count = -1, float = true })
				end, opts)
				vim.keymap.set("n", "]d", function()
					vim.diagnostic.jump({ count = 1, float = true })
				end, opts)
				vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
				vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, opts)
			end,
		})

		-- 6. Configure diagnostic display
		vim.diagnostic.config({
			virtual_text = true,
			-- UPDATE THIS SECTION:
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "✘",
					[vim.diagnostic.severity.WARN] = "▲",
					[vim.diagnostic.severity.HINT] = "⚑",
					[vim.diagnostic.severity.INFO] = "»",
				},
			},
			underline = true,
			update_in_insert = false,
			severity_sort = true,
			float = {
				border = "rounded",
				source = "always",
				header = "",
				prefix = "",
			},
		})
	end,
}
