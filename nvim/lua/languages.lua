-- mason
require("mason").setup()

local registry = require("mason-registry")

local tools = {
	"bash-language-server",
	"lua-language-server",
	"neocmakelsp",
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
	formatters_by_ft = {
		fish = { "fish_indent" },
		lua = { "stylua" },
	},
})

vim.api.nvim_create_user_command("Format", function()
	require("conform").format({
		lsp_format = "fallback",
	})
end, {})
