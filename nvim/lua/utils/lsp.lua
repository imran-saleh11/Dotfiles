local M = {}

M.on_attach = function(event)
  local client = vim.lsp.get_client_by_id(event.data.client_id)
  if not client then
    return
  end

  local bufnr = event.buf
  local keymap = vim.keymap.set

  local function opts(desc)
    return { noremap = true, silent = true, buffer = bufnr, desc = '[LSP]: ' .. desc }
  end

  -- Native LSP Keymaps
  local keymap = vim.keymap.set
  keymap('n', '<leader>ld', vim.lsp.buf.definition, opts('Definition'))
  keymap('n', '<leader>lD', vim.lsp.buf.declaration, opts('Declaration'))
  keymap('n', '<leader>lr', vim.lsp.buf.rename, opts('Rename'))
  keymap('n', '<leader>la', vim.lsp.buf.code_action, opts('Code action'))
  keymap('n', '<leader>lh', vim.lsp.buf.hover, opts('Hover'))
  keymap('n', '<leader>li', function()
    vim.lsp.buf.code_action {
      context = { only = { 'source.organizeImports' } },
      apply = true,
    }
  end, opts('Organize imports'))

  keymap('n', '<leader>lf', function()
    vim.lsp.buf.format { bufnr = bufnr }
  end, opts('Format'))

  keymap('n', '<leader>le', vim.diagnostic.open_float, opts('Line diagnostics'))
  keymap('n', '<leader>lq', vim.diagnostic.setloclist, opts('Diagnostics list'))

  -- Organize Imports (if supported)
  if client:supports_method('textDocument/codeAction') then
    keymap('n', '<leader>lo', function()
      vim.lsp.buf.code_action {
        context = { only = { 'source.organizeImports' }, diagnostics = {} },
        apply = true,
      }
      vim.defer_fn(function()
        vim.lsp.buf.format { bufnr = bufnr }
      end, 50)
    end, opts('Organize imports'))
  end
end

return M
