local lspconfig = require("lspconfig")
lspconfig.lua_ls.setup({})
--lspconfig.pyright.setup({})
lspconfig.zls.setup({})
lspconfig.ols.setup({})
lspconfig.ts_ls.setup({})
vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client then return end

		if vim.bo.filetype == "lua" or "py" or "odin" or "ts" then
			--format the current buffer on save
			vim.api.nvim_create_autocmd('BufWritePre', {
				buffer = args.buf,
				callback = function()
					vim.lsp.buf.format({ bufnr = args.buf, id = client.id })
				end,
			})
		end
	end,
})
