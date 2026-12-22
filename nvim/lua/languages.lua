-- mason
require("mason").setup()

local registry = require("mason-registry")

local tools = {
	"bash-language-server",
	"lua-language-server",
	"neocmakelsp",
	"prettier",
	"stylua",
	"termux-language-server",
}

-- automagically isntall missing tools
registry.refresh(function()
	for _, name in ipairs(tools) do
		local package = registry.get_package(name)

		if not package:is_installed() then
			package:install()
		end
	end
end)

-- lsp
vim.lsp.enable({
	"bashls",
	"clangd",
	"lua_ls",
	"neocmake",
	"termux_language_server",
})

vim.diagnostic.config({ virtual_text = true })

-- formatting
require("conform").setup({
	formatters = {
		prettier = { prepend_args = { "--trailing-comma", "none" } },
	},
	formatters_by_ft = {
		fish = { "fish_indent" },
		jsonc = { "prettier" },
		lua = { "stylua" },
	},
})

vim.api.nvim_create_user_command("Format", function()
	require("conform").format({ lsp_format = "fallback", quiet = true }, function(err, did_edit)
		if err then
			vim.notify(err, vim.log.levels.WARN)
		else
			vim.notify(did_edit and "Formatted" or "No changes needed")
		end
	end)
end, {})
