local M = { 'williamboman/mason-lspconfig.nvim' }

M.lazy = true

-- Stay on 1.x: 2.x moves to vim.lsp.config and needs Neovim 0.11.
M.version = '^1'

M.dependencies = {
  'neovim/nvim-lspconfig',
  'williamboman/mason.nvim',
}

M.opts = function()
  local servers = {
    'bashls',
    'cssls',
    'dockerls',
    'eslint',
    'elixirls',
    'html',
    'jsonls',
    'lua_ls',
    'pyright',
    'rust_analyzer',
    'sqlls',
    'ts_ls',
    'yamlls',
  }

  if vim.fn.executable('go') == 1 then
    vim.list_extend(servers, { 'gopls', 'jsonnet_ls' })
  end

  return { ensure_installed = servers }
end

return M
