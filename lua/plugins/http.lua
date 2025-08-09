return {
  -- HTTP client for API testing
  {
    "rest-nvim/rest.nvim",
    ft = "http",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("rest-nvim").setup({
        result_split_horizontal = false,
        result_split_in_place = false,
        skip_ssl_verification = false,
        encode_url = true,
        highlight = {
          enabled = true,
          timeout = 150,
        },
        result = {
          show_url = true,
          show_http_info = true,
          show_headers = true,
          formatters = {
            json = "jq",
            html = function(body)
              return vim.fn.system({"tidy", "-i", "-q", "-"}, body)
            end
          },
        },
        jump_to_request = false,
        env_file = '.env',
        custom_dynamic_variables = {},
        yank_dry_run = true,
      })
      
      vim.keymap.set("n", "<leader>rr", "<Plug>RestNvim", { desc = "Run HTTP request" })
      vim.keymap.set("n", "<leader>rp", "<Plug>RestNvimPreview", { desc = "Preview HTTP request" })
      vim.keymap.set("n", "<leader>rl", "<Plug>RestNvimLast", { desc = "Re-run last HTTP request" })
    end,
  },
  
  -- Alternative HTTP client with better UI
  {
    "mistweaverco/kulala.nvim",
    ft = "http",
    config = function()
      require('kulala').setup({
        default_view = "headers_body",
        debug = false,
      })
      
      vim.keymap.set("n", "<leader>kr", function() require('kulala').run() end, { desc = "Run HTTP request (Kulala)" })
      vim.keymap.set("n", "<leader>kc", function() require('kulala').copy() end, { desc = "Copy HTTP request as curl" })
      vim.keymap.set("n", "<leader>ki", function() require('kulala').inspect() end, { desc = "Inspect HTTP request" })
    end,
  },
}