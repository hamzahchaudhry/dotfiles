vim.cmd("packadd! nohlsearch")

vim.pack.add({
	"https://github.com/ellisonleao/gruvbox.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/folke/lazydev.nvim",
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/nvim-treesitter/nvim-treesitter-context",
	"https://github.com/ibhagwan/fzf-lua",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/stevearc/conform.nvim",
})

vim.cmd.colorscheme("gruvbox")

require("lazydev").setup()
require("lualine").setup({ sections = { lualine_x = { "filetype" } } })
require("nvim-treesitter").install({ "cpp" })
require("fzf-lua").setup()
