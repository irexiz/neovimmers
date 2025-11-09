return {
  'ibhagwan/fzf-lua',
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  'vijaymarupudi/nvim-fzf',
  cmd = { 'FzfLua' },
  keys = {
    { '<leader>f', '<cmd>FzfLua files<cr>',                                  desc = 'Find files' },
    { '<leader>s', '<cmd>FzfLua live_grep<cr>',                              desc = 'Live grep' },
    { '<leader>g', function() require 'fzf-lua'.diagnostics_workspace() end, desc = 'Workspace diagnostics' },
  },
  config = function()
    local fzf_lua = require 'fzf-lua'

    fzf_lua.register_ui_select()

    fzf_lua.setup {
      -- Global settings
      winopts = {
        height = 0.85,
        width = 0.80,
        preview = {
          default = 'bat',
          layout = 'vertical',
          vertical = 'up:65%',
          scrollbar = false,
          wrap = true,
        },
        fullscreen = true,
      },
      keymap = {
        fzf = {
          ['tab'] = 'down',
          ['shift-tab'] = 'up',
          ['ctrl-a'] = 'select-all',
          ['ctrl-d'] = 'deselect-all',
        },
        builtin = {
          ['<C-f>'] = 'toggle-fullscreen',
          ['<C-r>'] = 'toggle-preview-wrap',
        },
      },
      files = {
        prompt = 'Files❯ ',
        file_icons = true,
        git_icons = true,
        multiprocess = true,
      },
      diagnostics = {
        prompt = 'Diagnostics❯ ',
        previewer = 'builtin',
        preview_bufopts = {
          filetype = 'rust',
          syntax = 'on',
          bufhidden = 'wipe',
        },
        winopts = {
          height = 0.7,
          width = 0.85,
          title = 'Diagnostics',
        },
        file_icons = true,
        git_icons = false,
        severity_sort = true,
        severity_limit = vim.diagnostic.severity.HINT,
      },
      grep = {
        prompt = 'Rg❯ ',
        input_prompt = 'Grep For❯ ',
        git_icons = true,
        file_icons = true,
        no_header = true,
      },
      buffers = {
        prompt = 'Buffers❯ ',
        file_icons = true,
        color_icons = true,
      },
      previewers = {
        builtin = {
          syntax = true,
          syntax_limit_b = 1024 * 1024,
          treesitter = { enabled = true },
        },
      },
    }
  end,
}
