return {
  'hrsh7th/nvim-cmp',
  event = 'InsertEnter',
  dependencies = {
    -- autopairing of (){}[] etc
    {
      'windwp/nvim-autopairs',
      lazy = false,
      opts = {
        fast_wrap = {},
        disable_filetype = { 'TelescopePrompt', 'vim' },
      },
      config = function(_, opts)
        require 'nvim-autopairs'.setup(opts)

        local cmp_autopairs = require 'nvim-autopairs.completion.cmp'
        require 'cmp'.event:on('confirm_done', cmp_autopairs.on_confirm_done())
      end,
    },

    {
      'L3MON4D3/LuaSnip',
      config = function()
        require 'configs.luasnip'
      end,
      dependencies = {
        'rafamadriz/friendly-snippets',
      },
    },

    'saadparwaiz1/cmp_luasnip',
    'hrsh7th/cmp-nvim-lsp',
    'hrsh7th/cmp-nvim-lua',
    'hrsh7th/cmp-nvim-lsp-signature-help',
    'hrsh7th/cmp-path',
    'hrsh7th/cmp-buffer',
  },
}
