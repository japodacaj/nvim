return {
  -- TypeScript tools
  {
    "pmizio/typescript-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    ft = { "javascript", "javascriptreact", "javascript.jsx", "typescript", "typescriptreact", "typescript.tsx" },
    opts = {
      settings = {
        separate_diagnostic_server = true,
        publish_diagnostic_on = "insert_leave",
        expose_as_code_action = {},
        tsserver_path = nil,
        tsserver_plugins = {},
        tsserver_max_memory = "auto",
        tsserver_format_options = {},
        tsserver_file_preferences = {
          includeInlayParameterNameHints = "all",
          includeInlayParameterNameHintsWhenArgumentMatchesName = false,
          includeInlayFunctionParameterTypeHints = true,
          includeInlayVariableTypeHints = true,
          includeInlayPropertyDeclarationTypeHints = true,
          includeInlayFunctionLikeReturnTypeHints = true,
          includeInlayEnumMemberValueHints = true,
        },
        tsserver_locale = "en",
        complete_function_calls = false,
        include_completions_with_insert_text = true,
        jsx_close_tag = {
          enable = true,
          filetypes = { "javascriptreact", "typescriptreact" },
        },
      },
    },
  },
  
  -- Package info for package.json
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    ft = "json",
    config = function()
      require("package-info").setup({
        colors = {
          up_to_date = "#3C4048",
          outdated = "#d19a66",
        },
        icons = {
          enable = true,
          style = {
            up_to_date = "|  ",
            outdated = "|  ",
          },
        },
        autostart = true,
        hide_up_to_date = true,
        hide_unstable_versions = false,
      })
      
      -- Keymaps
      vim.keymap.set("n", "<leader>ns", require("package-info").show, { silent = true, noremap = true })
      vim.keymap.set("n", "<leader>nc", require("package-info").hide, { silent = true, noremap = true })
      vim.keymap.set("n", "<leader>nt", require("package-info").toggle, { silent = true, noremap = true })
      vim.keymap.set("n", "<leader>nu", require("package-info").update, { silent = true, noremap = true })
      vim.keymap.set("n", "<leader>nd", require("package-info").delete, { silent = true, noremap = true })
      vim.keymap.set("n", "<leader>ni", require("package-info").install, { silent = true, noremap = true })
      vim.keymap.set("n", "<leader>np", require("package-info").change_version, { silent = true, noremap = true })
    end,
  },
  
  -- Import cost
  {
    "barrett-ruth/import-cost.nvim",
    build = "sh install.sh npm",
    ft = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
    config = function()
      require("import-cost").setup()
    end,
  },
  
  -- Better JSX/TSX support
  {
    "windwp/nvim-ts-autotag",
    ft = { "javascript", "javascriptreact", "typescript", "typescriptreact", "html", "xml" },
    config = function()
      require("nvim-ts-autotag").setup({
        opts = {
          enable_close = true,
          enable_rename = true,
          enable_close_on_slash = false,
        },
      })
    end,
  },
  
  -- JS/TS context
  {
    "nvim-treesitter/nvim-treesitter-context",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("treesitter-context").setup({
        enable = true,
        max_lines = 3,
        min_window_height = 0,
        line_numbers = true,
        multiline_threshold = 20,
        trim_scope = "outer",
        mode = "cursor",
        separator = nil,
        zindex = 20,
        on_attach = nil,
      })
    end,
  },
}