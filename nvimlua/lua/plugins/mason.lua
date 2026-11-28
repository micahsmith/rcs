local M = { 'williamboman/mason.nvim' }

M.build = ':MasonUpdate'
M.lazy = true

-- Stay on 1.x: 2.x moves to vim.lsp.config and needs Neovim 0.11.
M.version = '^1'

M.opts = {}

return M
