local map = vim.keymap.set

map('n', '<Space>', '<Nop>', { silent = true })
map('n', ';', ':', { desc = 'CMD enter command mode' })
map('n', '<leader>;', ':NvimTreeToggle<CR>', { silent = true })

-- turn off annoying history
map('', 'q:', '<nop>')

map('', 'H', '^')
map('', 'L', '$')
map('n', '<leader>m', 'ct_')
map('n', '<C-f>', ':sus<CR>')
map('v', '<C-h>', '<cmd>noh<CR>')
map('n', '<C-h>', '<cmd>noh<CR>')


-- Comment
map('n', '<leader>cc', 'gcc', { desc = 'toggle comment', remap = true })
map('v', '<leader>c', 'gc', { desc = 'toggle comment', remap = true })

map('n', '<leader>s', ':FzfLua live_grep<CR>')
map('n', '<leader>f', ':FzfLua files<CR>')
map('n', '<leader>g', function()
  require 'fzf-lua'.diagnostics_workspace()
end)

map('n', '<leader>p', ":lua require('neoclip.fzf')()<CR>")

-- Resize windows
map('n', '<C-Up>', ':resize -2<CR>', { desc = 'Decrease window height' })
map('n', '<C-Down>', ':resize +2<CR>', { desc = 'Increase window height' })
map('n', '<C-Left>', ':vertical resize -2<CR>', { desc = 'Decrease window width' })
map('n', '<C-Right>', ':vertical resize +2<CR>', { desc = 'Increase window width' })

-- Buffer navigation
map('n', '<leader>bd', ':bdelete<CR>', { desc = 'Delete buffer' })
map('n', '<leader>bn', ':enew<CR>', { desc = 'New buffer' })

-- Better indenting
map('v', '<', '<gv', { desc = 'Indent left' })
map('v', '>', '>gv', { desc = 'Indent right' })

-- Move lines
map('n', '<A-j>', ':m .+1<CR>==', { desc = 'Move line down' })
map('n', '<A-k>', ':m .-2<CR>==', { desc = 'Move line up' })
map('v', '<A-j>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
map('v', '<A-k>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })

-- Diagnostic navigation
map('n', '[d', function() vim.diagnostic.jump { count = 1, float = true } end, { desc = 'Previous diagnostic' })
map('n', ']d', function() vim.diagnostic.jump { count = -1, float = true } end, { desc = 'Next diagnostic' })
map('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic' })
map('n', '<leader>l', vim.diagnostic.setloclist, { desc = 'Diagnostic list' })
