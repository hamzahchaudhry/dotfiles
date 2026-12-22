local config_group = vim.api.nvim_create_augroup("config", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
	group = config_group,
	desc = "highlight yanked text",
	callback = function()
		vim.hl.hl_op()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = config_group,
	pattern = { "c", "cpp" },
	desc = "enable treesitter highlighting",
	callback = function()
		vim.treesitter.start()
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = config_group,
	desc = "enable LSP completion",
	callback = function(event)
		local client = assert(vim.lsp.get_client_by_id(event.data.client_id))

		if client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, event.buf, {
				autotrigger = true,
			})
		end
	end,
})
