return {
	'stevearc/conform.nvim',
	commit = '8314f4c',
	opts = {
		formatters_by_ft = {
			go = { 'gofumpt' },
			markdown = { 'prettier' },
			yaml = { 'prettier' },
			javascript = { 'prettier' },
			typescript = { 'prettier' },
			typescriptreact = { 'prettier' },
			python = {
				-- Fix auto-fixable lint errors
				'ruff_fix',
				-- Organize imports
				'ruff_organize_imports',
				-- Run the ruff formatter
				'ruff_format',
			},
			sql = { 'pg_format' },
			typst = { 'typstyle' }
		},
	},
	keys = {
		{
			'<leader>fm',
			function()
				require('conform').format { lsp_fallback = true }
			end,
			mode = 'n',
			desc = 'format file with conform',
		}
	},
}
