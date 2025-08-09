return {
  -- Docker support
  {
    "dgrbrady/nvim-docker",
    ft = { "dockerfile" },
    dependencies = { "nvim-lua/plenary.nvim" },
  },
  
  -- Enhanced YAML support for Kamal, database.yml, etc.
  {
    "cuducos/yaml.nvim",
    ft = { "yaml", "yml" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
  },
  
  -- Kubernetes/Docker compose navigation
  {
    "someone-stole-my-name/yaml-companion.nvim",
    ft = { "yaml", "yml" },
    dependencies = {
      "neovim/nvim-lspconfig",
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
    },
    config = function()
      require("telescope").load_extension("yaml_schema")
      local cfg = require("yaml-companion").setup({
        builtin_matchers = {
          kubernetes = { enabled = true },
          cloud_init = { enabled = true },
        },
        schemas = {
          {
            name = "Kamal Deploy",
            uri = "https://raw.githubusercontent.com/basecamp/kamal/main/lib/kamal/configuration/schema.yml",
          },
          {
            name = "Docker Compose",
            uri = "https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json",
          },
        },
        lspconfig = {
          settings = {
            yaml = {
              validate = true,
              schemaStore = {
                enable = false,
                url = "",
              },
            },
          },
        },
      })
      require("lspconfig")["yamlls"].setup(cfg)
      
      vim.keymap.set("n", "<leader>ys", function() require("telescope").extensions.yaml_schema.yaml_schema() end, { desc = "Select YAML Schema" })
    end,
  },
  
  -- Environment variable management
  {
    "ellisonleao/dotenv.nvim",
    config = function()
      require('dotenv').setup({
        enable_on_load = true,
        verbose = false,
      })
    end,
  },
}