-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself
  use 'wbthomason/packer.nvim'


  use {
	  'nvim-telescope/telescope.nvim', tag = '0.1.8',
	  -- or                            , branch = '0.1.x',
	  requires = { {'nvim-lua/plenary.nvim'} }
  }
  use({
  	"sainnhe/everforest",
	name = "everforest",
	config = function()
		vim.cmd("colorscheme everforest")
	end })

	use("nvim-treesitter/nvim-treesitter", { run = ":TSUpdate" })
	use("theprimeagen/harpoon", { run = ":TSUpdate" })
	use("mbbill/undotree")
	use('tpope/vim-fugitive')
	use {
		"neovim/nvim-lspconfig",
		config = function()
			require("lspconfig").lua_ls.setup {}
		end,
	}

	use('nvim-mini/mini.nvim')
use({ "folke/lazydev.nvim", ft = { "lua" }}) -- load only for Lua files

end)
