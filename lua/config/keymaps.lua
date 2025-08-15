-- Explore
vim.keymap.set('n', '<leader>pv', vim.cmd.Ex)

local opts = { noremap = true, silent = true }

-- Tabulation
vim.keymap.set('n', '<Tab>', '>>', opts)
vim.keymap.set('n', '<S-Tab>', '<<', opts)
vim.keymap.set('v', '<Tab>', '>gv', opts)
vim.keymap.set('v', '<S-Tab>', '<gv', opts)

-- LSP
vim.keymap.set('n', 'gd', function () vim.lsp.buf.definition() end, opts)
vim.keymap.set('n', 'gD', function () vim.lsp.buf.declaration() end, opts)
vim.keymap.set('n', '<leader>vws', function () vim.lsp.buf.workspace_symbol() end, opts)
vim.keymap.set('n', '<leader>vd', function () vim.diagnostic.open_float() end, opts)
vim.keymap.set('n', '[d', function () vim.diagnostic.goto_next() end, opts)
vim.keymap.set('n', ']d', function () vim.diagnostic.goto_prev() end, opts)

vim.keymap.set('n', '<leader>vca', function () vim.lsp.buf.code_action() end, opts)
vim.keymap.set('n', '<leader>vrr', function () vim.lsp.buf.references() end, opts)
vim.keymap.set('n', '<leader>vrn', function () vim.lsp.buf.rename() end, opts)
vim.keymap.set('n', '<C-h>', function () vim.lsp.buf.signature_help() end, opts)

-- Move highlighted
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv")

-- Jumping
vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')
vim.keymap.set('n', 'n', 'nzzzv')
vim.keymap.set('n', 'N', 'Nzzzv')

-- Pasting without loosing
vim.keymap.set('x', '<leader>p', '\"_dP')

-- Avoid Q
vim.keymap.set('n', 'Q', '<nop>')


