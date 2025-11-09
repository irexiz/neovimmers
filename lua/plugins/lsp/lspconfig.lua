return {
  'neovim/nvim-lspconfig',
  lazy = false,
  dependencies = {
    'b0o/schemastore.nvim',
  },
  config = function()
    local clsp = require 'configs.lspconfig'

    local servers = {
      rust_analyzer = {
        settings = {
          ['rust-analyzer'] = {
            cargo = {
              allFeatures = true,
            },
          },
        },
      },
      lua_ls = {
        settings = {
          Lua = {
            runtime = {
              version = 'LuaJIT',
            },
            diagnostics = {
              globals = { 'vim' }, -- Recognize vim global
            },
            workspace = {
              library = vim.api.nvim_get_runtime_file('', true),
              checkThirdParty = false,
            },
            telemetry = { enable = false },
            format = {
              enable = true,
              defaultConfig = {
                indent_style = 'space',
                indent_size = '2',
                quote_style = 'single',
                call_arg_parentheses = 'remove',
              },
            },
          },
        },
      },
      nil_ls = {
        settings = {
          ['nil'] = {
            formatting = {
              command = { 'alejandra' },
            },
            nix = {
              flake = {
                autoArchive = true,
              },
            },
          },
        },
      }
    }

    for name, opts in pairs(servers) do
      opts.on_init = clsp.on_init
      opts.on_attach = clsp.generate_on_attach(opts.on_attach)
      opts.capabilities = clsp.capabilities

      vim.lsp.config[name] = opts
    end

    -- enable LSP servers
    for name, _ in pairs(servers) do
      vim.lsp.enable(name)
    end

    -- LSP UI
    local border = 'rounded'
    local x = vim.diagnostic.severity
    vim.diagnostic.config {
      virtual_text = true,
      signs = { text = { [x.ERROR] = '', [x.WARN] = '', [x.INFO] = '', [x.HINT] = '󰌵' } },
      float = { border = border },
      underline = true,
    }

    -- Gutter
    vim.fn.sign_define('CodeActionSign', { text = '󰉁', texthl = 'CodeActionSignHl' })

    -- autoformat
    vim.api.nvim_create_autocmd('BufWritePost', {
      callback = function()
        vim.lsp.buf.format { async = true }
      end,
    })
  end,
}
