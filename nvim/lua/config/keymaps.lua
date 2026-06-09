-- ================================================================================================
-- TITLE: NeoVim keymaps
-- ABOUT: sets some quality-of-life keymaps
-- ================================================================================================

-- Center screen when jumping
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Next search result (centered)' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Previous search result (centered)' })
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Half page down (centered)' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Half page up (centered)' })

-- Buffer navigation
vim.keymap.set('n', '<leader>bn', '<Cmd>bnext<CR>', { desc = 'Next buffer' })
vim.keymap.set('n', '<leader>bp', '<Cmd>bprevious<CR>', { desc = 'Previous buffer' })
vim.keymap.set('n', '<leader>bs', '<Cmd>set showtabline=2<CR>', { desc = 'Show tabline' })
vim.keymap.set('n', '<Tab>', '<Cmd>bnext<CR>', { desc = 'Next buffer' })
vim.keymap.set('n', '<S-Tab>', '<Cmd>bprevious<CR>', { desc = 'Previous buffer' })

-- Better window navigation
vim.keymap.set("n", "<leader>v", "<C-w>v", { desc = "Vertical split" })
vim.keymap.set("n", "<leader>w", "<C-w>w", { desc = "move buffer focus" })
vim.keymap.set("n", "<leader>c", "<C-w>c", { desc = "close buffer" })

-- Splitting & Resizing
vim.keymap.set('n', '<leader>sv', '<Cmd>vsplit<CR>', { desc = 'Split window vertically' })
vim.keymap.set('n', '<leader>sh', '<Cmd>split<CR>', { desc = 'Split window horizontally' })
vim.keymap.set('n', '<C-Up>', '<Cmd>resize +2<CR>', { desc = 'Increase window height' })
vim.keymap.set('n', '<C-Down>', '<Cmd>resize -2<CR>', { desc = 'Decrease window height' })
vim.keymap.set('n', '<C-Left>', '<Cmd>vertical resize -2<CR>', { desc = 'Decrease window width' })
vim.keymap.set('n', '<C-Right>', '<Cmd>vertical resize +2<CR>', { desc = 'Increase window width' })

-- Better indenting in visual mode
vim.keymap.set('v', '<', '<gv', { desc = 'Indent left and reselect' })
vim.keymap.set('v', '>', '>gv', { desc = 'Indent right and reselect' })

-- Better J behavior
vim.keymap.set('n', 'J', 'mzJ`z', { desc = 'Join lines and keep cursor position' })

-- Keep last yanked when pasting
vim.keymap.set('v', 'p', '"_dP', { noremap = true, silent = true })

-- Save file with Ctrl+S
vim.keymap.set({ 'n', 'i' }, '<C-s>', '<Cmd>w<CR>', { desc = 'Save file' })

-- Quick config editing
vim.keymap.set('n', '<leader>rc', '<Cmd>e ~/.config/nvim/init.lua<CR>', { desc = 'Edit config' })

-- Reload nvim config and theme
vim.keymap.set('n', '<leader>rr', function()
  vim.cmd.source(vim.fn.stdpath 'config' .. '/init.lua')
  require('utils.theme').load_theme()
  vim.notify('Config and theme reloaded!', vim.log.levels.INFO)
end, { desc = 'Reload config and theme' })

-- Reload current file (check for external changes)
vim.keymap.set('n', '<leader>fl', '<Cmd>checktime<CR>', { desc = 'Reload file (check for changes)' })

-- Markdown keymaps
vim.keymap.set('n', '<leader>mc', '<Cmd>MarkdownCheckbox<CR>', { desc = 'Toggle markdown checkbox' })
vim.keymap.set('n', '<leader>mp', '<Cmd>MarkdownPreview<CR>', { desc = 'Open markdown preview' })
vim.keymap.set('n', '<leader>mt', '<Cmd>MarkdownPreviewToggle<CR>', { desc = 'Toggle markdown preview' })
vim.keymap.set('n', '<leader>ms', '<Cmd>MarkdownPreviewStop<CR>', { desc = 'Stop markdown preview' })

-- Paste operations
vim.keymap.set("x", "p", [["_dP]])
vim.keymap.set('n', 's', '"_cl')
vim.keymap.set('v', 's', '"_c')

-- Moving selected line in visual mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "moves lines down in visual selection" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "moves lines up in visual selection" })

-- Global Replace
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>//gI<Left><Left><Left>]])

-- Better indenting in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Template picker
vim.keymap.set("n", "<leader>t", function()
  require("template_picker").pick_template()
end, { desc = "Insert template for filetype" })

-- Lsp stuff
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename, { desc = "Rename Symbol" })
vim.keymap.set("n", "<leader>ld", vim.lsp.buf.definition, { desc = "Go to Definition" })
vim.keymap.set("n", "<leader>lh", vim.lsp.buf.hover, { desc = "Hover Docs" })
vim.keymap.set("n", "<leader>li", vim.lsp.buf.implementation, { desc = "Go to Implementation" })
vim.keymap.set("n", "<leader>lt", vim.lsp.buf.type_definition, { desc = "Type Definition" })

