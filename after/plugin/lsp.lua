require('mini.snippets').setup({})
require('mini.completion').setup({})

vim.lsp.enable({'eslint', 'lua_ls', 'html'})

vim.keymap.set('n', '<C-p>', '<cmd>lua vim.diagnostic.goto_prev()<cr>')
vim.keymap.set('n', '<C-n>', '<cmd>lua vim.diagnostic.goto_next()<cr>')

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(event)
		local buffmap = function(mode, rhs, lhs)
			vim.keymap.set(mode, rhs, lhs, {buffer = event.buf})
		end

		bufmap('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>')
		bufmap('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>')
		bufmap('n', '<leader>vws', '<cmd>lua vim.lsp.buf.workspace_symbol()<cr>')
		bufmap('n', '<leader>vd', '<cmd>lua vim.lsp.buf.open_float()<cr>')
		bufmap('n', '<leader>vca', '<cmd>lua vim.lsp.buf.code_action()<cr>')
		bufmap('n', '<leader>vrr', '<cmd>lua vim.lsp.buf.references()<cr>')
		bufmap('n', '<leader>vrn', '<cmd>lua vim.lsp.buf.rename()<cr>')
	end,
	})

