-- ================================================================================================
-- TITLE : conform.nvim
-- ABOUT : For auto formatting
-- LINKS : conform.nvim   https://github.com/stevearc/conform.nvim
-- ================================================================================================

return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>f',
      function()
        require('conform').format { async = true, lsp_format = 'fallback' }
      end,
      mode = '',
      desc = 'Format buffer',
    },
  },
  opts = {
    notify_on_error = false,
    formatters_by_ft = {
      lua = { 'stylua' },
      python = { 'ruff_format' },
      javascript = { 'prettierd' },
      javascriptreact = { 'prettierd' },
      typescript = { 'prettierd' },
      typescriptreact = { 'prettierd' },
      html = { 'prettierd' },
      css = { 'prettierd' },
      scss = { 'prettierd' },
      json = { 'prettierd' },
      jsonc = { 'prettierd' },
      markdown = { 'prettierd' },
      yaml = { 'prettierd' },
      c = { 'clang-format' },
      cpp = { 'clang-format' },
      bash = { 'shfmt' },
      nix = { 'alejandra' },
    },
  },
}
