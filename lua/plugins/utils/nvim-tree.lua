return {
  'nvim-tree/nvim-tree.lua',
  enabled = true,
  cmd = { 'NvimTreeToggle', 'NvimTreeOpen', 'NvimTreeFocus' },
  init = function()
    vim.keymap.set('n', '<space>;', '<cmd>NvimTreeToggle<cr>', { desc = 'Toggle NvimTree' })
  end,
  config = function()
    local nvtree = require 'nvim-tree'
    local api = require 'nvim-tree.api'

    -- custom mappings
    local function custom_on_attach(bufnr)
      local function opts(desc)
        return { desc = 'nvim-tree: ' .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
      end

      api.config.mappings.default_on_attach(bufnr)
      local map = vim.keymap.set
      map('n', '+', api.tree.change_root_to_node, opts 'CD')
      map('n', '?', api.tree.toggle_help, opts 'Help')
      map('n', 's', api.node.open.vertical, opts 'Vertical Split')
      map('n', '"', api.node.open.horizontal, opts 'Horizontal Split')
    end

    nvtree.setup {
      on_attach = custom_on_attach,
      sync_root_with_cwd = true,
      respect_buf_cwd = true,
      update_focused_file = {
        enable = true,
        update_root = true,
      },
      filters = { custom = { '^.git$' } },
      git = { enable = true },
      renderer = {
        highlight_git = 'none',
        icons = {
          glyphs = {
            folder = {
              default = '',
              open = '',
              empty = '',
              empty_open = '',
            },
            git = {
              unstaged = '',
              staged = '',
              unmerged = '',
              renamed = '',
              untracked = '',
              deleted = '',
              ignored = '󰴲',
            },
          },
        },
      },
      view = {
        width = 30,
        side = 'right',
      },
    }
  end,
}
