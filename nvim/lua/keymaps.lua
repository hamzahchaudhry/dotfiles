local fzf = require("fzf-lua")

vim.keymap.set("n", "<leader>h", function()
	vim.cmd.LspClangdSwitchSourceHeader()
end, {
	desc = "switch source/header",
})

vim.keymap.set("n", "<leader>f", fzf.files, {
	desc = "find files",
})

vim.keymap.set("n", "<leader>b", fzf.buffers, {
	desc = "find buffers",
})

vim.keymap.set("n", "<leader>g", fzf.live_grep, {
	desc = "search project",
})

vim.keymap.set("i", "<C-Space>", vim.lsp.completion.get, {
	desc = "trigger completion",
})
