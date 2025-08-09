return {
  -- Rails navigation and commands
  {
    "tpope/vim-rails",
    ft = { "ruby", "eruby", "haml" },
    config = function()
      vim.g.rails_projections = {
        ["app/controllers/*_controller.rb"] = {
          test = {
            "spec/requests/{}_spec.rb",
            "spec/controllers/{}_controller_spec.rb",
            "test/controllers/{}_controller_test.rb"
          },
        },
        ["app/models/*.rb"] = {
          test = {
            "spec/models/{}_spec.rb",
            "test/models/{}_test.rb"
          },
        },
        ["app/views/*.html.erb"] = {
          alternate = "app/controllers/{dirname}_controller.rb"
        },
      }
    end,
  },
  
  -- Ruby/Rails specific text objects
  {
    "RRethy/nvim-treesitter-textsubjects",
    lazy = false,
    config = function()
      require('nvim-treesitter.configs').setup {
        textsubjects = {
          enable = true,
          prev_selection = ',',
          keymaps = {
            ['.'] = 'textsubjects-smart',
            [';'] = 'textsubjects-container-outer',
            ['i;'] = 'textsubjects-container-inner',
          },
        },
      }
    end
  },
  
  -- Better Ruby indentation and syntax
  {
    "vim-ruby/vim-ruby",
    ft = { "ruby", "eruby" },
  },
  
  -- Bundler integration
  {
    "tpope/vim-bundler",
    ft = { "ruby" },
  },
  
  -- Database viewer
  {
    "tpope/vim-dadbod",
    cmd = { "DB" },
  },
  
  {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
      { 'tpope/vim-dadbod', lazy = true },
      { 'kristijanhusak/vim-dadbod-completion', ft = { 'sql', 'mysql', 'plsql' }, lazy = true },
    },
    cmd = {
      'DBUI',
      'DBUIToggle',
      'DBUIAddConnection',
      'DBUIFindBuffer',
    },
    init = function()
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_win_position = 'left'
      vim.g.db_ui_winwidth = 40
      
      -- Auto-setup completion for SQL files
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "sql", "mysql", "plsql" },
        callback = function()
          require("cmp").setup.buffer({
            sources = {
              { name = "vim-dadbod-completion" },
              { name = "buffer" },
            },
          })
        end,
      })
    end,
  },
  
  -- Endwise - automatically add end keywords
  {
    "RRethy/nvim-treesitter-endwise",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require('nvim-treesitter.configs').setup {
        endwise = {
          enable = true,
        },
      }
    end,
  },
  
  -- Test runner
  {
    "vim-test/vim-test",
    ft = { "ruby", "javascript", "typescript", "javascriptreact", "typescriptreact" },
    config = function()
      vim.g['test#strategy'] = 'neovim'
      vim.g['test#neovim#term_position'] = 'vert'
      vim.g['test#javascript#runner'] = 'jest'
      vim.g['test#ruby#rspec#executable'] = 'bundle exec rspec'
      vim.g['test#ruby#minitest#executable'] = 'bundle exec rails test'
      
      vim.keymap.set('n', '<leader>tn', ':TestNearest<CR>')
      vim.keymap.set('n', '<leader>tf', ':TestFile<CR>')
      vim.keymap.set('n', '<leader>ts', ':TestSuite<CR>')
      vim.keymap.set('n', '<leader>tl', ':TestLast<CR>')
      vim.keymap.set('n', '<leader>tv', ':TestVisit<CR>')
    end,
  },
  
  -- Stimulus.js support for Hotwire
  {
    "ElPiloto/significant.nvim",
    ft = { "javascript", "typescript", "html", "eruby" },
    config = function()
      require("significant").setup({})
    end,
  },
  
  -- Rubocop integration
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require("lint")
      
      lint.linters_by_ft = {
        ruby = { "rubocop" },
        javascript = { "eslint" },
        typescript = { "eslint" },
        javascriptreact = { "eslint" },
        typescriptreact = { "eslint" },
        css = { "stylelint" },
        scss = { "stylelint" },
        sass = { "stylelint" },
      }
      
      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },
}