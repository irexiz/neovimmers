return {
  'lewis6991/hover.nvim',
  lazyh = false,
  config = function()
    require 'hover'.setup {
      init = function()
        require 'hover.providers.lsp'
        require 'hover.providers.diagnostic'
      end,
      preview_opts = {
        border = 'single',
      },
      preview_window = false,
      title = true,
    }

    vim.keymap.set('n', 'K', require 'hover'.hover, { desc = 'hover.nvim' })
    vim.keymap.set('n', 'gK', require 'hover'.hover_select, { desc = 'hover.nvim (select)' })
    vim.keymap.set('n', '<C-p>', function()
      require 'hover'.hover_switch 'previous'
    end, { desc = 'hover.nvim (previous source)' })
    vim.keymap.set('n', '<C-n>', function()
      require 'hover'.hover_switch 'next'
    end, { desc = 'hover.nvim (next source)' })

    vim.o.mousemoveevent = false
  end,
}
