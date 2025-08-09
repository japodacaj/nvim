# Neovim Configuration for Rails Development

A modern Neovim setup optimized for Rails development with JavaScript/TypeScript and CSS support. Based on Typecraft's Rails config with extensive enhancements for modern web development.

## 📦 Core Components

### Plugin Manager
- **Lazy.nvim** - Modern plugin manager with lazy loading

### File Structure
```
~/.config/nvim/
├── init.lua                 # Entry point
├── lua/
│   ├── vim-options.lua     # Core Vim settings & keymaps
│   ├── plugins.lua         # Plugin loader (empty, uses modular files)
│   └── plugins/
│       ├── catppuccin.lua  # Theme configuration
│       ├── completions.lua # Auto-completion setup
│       ├── debugging.lua   # DAP debugger configuration
│       ├── devops.lua      # Docker, Kamal, YAML support
│       ├── formatting.lua  # Code formatters & linters
│       ├── http.lua        # HTTP/API testing clients
│       ├── javascript.lua  # JS/TS specific tooling
│       ├── lsp-config.lua  # Language Server Protocol setup
│       ├── oil.lua         # File explorer
│       ├── productivity.lua # Git, TODO, navigation tools
│       ├── rails.lua       # Rails-specific plugins
│       ├── telescope.lua   # Fuzzy finder
│       ├── treesitter.lua  # Syntax highlighting & parsing
│       └── ui.lua          # UI enhancements
└── lazy-lock.json          # Plugin version lock file
```

## 🚀 Language Support

### Ruby/Rails
- **LSP**: Ruby LSP with full Rails support
- **Linting**: Rubocop integration
- **Testing**: Minitest & RSpec support via vim-test
- **Rails Navigation**: vim-rails for quick jumps between models/views/controllers
- **Hotwire**: Stimulus.js support with significant.nvim

### JavaScript/TypeScript
- **LSP**: TypeScript Language Server with inlay hints
- **Linting**: ESLint with auto-fix on save
- **Frameworks**: React/JSX/TSX support with auto-tag closing
- **Package Management**: Package.json dependency viewer
- **Import Cost**: Display import sizes inline

### CSS/Styling
- **LSP**: CSS, SCSS, Less language servers
- **Tailwind**: Full Tailwind CSS IntelliSense (works in ERB files)
- **Emmet**: HTML/CSS abbreviations
- **Color Preview**: Visual color display in CSS files

### Database
- **PostgreSQL**: Full SQL completion and syntax
- **UI**: vim-dadbod with visual database explorer
- **Completion**: Context-aware SQL completions

## ⌨️ Key Mappings

### Leader Key: `<Space>`

### Essential Navigation
| Key | Action |
|-----|--------|
| `<C-h/j/k/l>` | Navigate between splits |
| `<Tab>` | Next buffer |
| `<S-Tab>` | Previous buffer |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Browse buffers |

### LSP & Code Intelligence
| Key | Action |
|-----|--------|
| `K` | Hover documentation |
| `<leader>gd` | Go to definition |
| `<leader>gr` | Find references |
| `<leader>gi` | Go to implementation |
| `<leader>gt` | Go to type definition |
| `<leader>ca` | Code actions |
| `<leader>rn` | Rename symbol |
| `<leader>gf` | Format document |
| `[d` / `]d` | Previous/Next diagnostic |
| `<leader>e` | Show diagnostic float |

### Testing
| Key | Action |
|-----|--------|
| `<leader>tn` | Test nearest |
| `<leader>tf` | Test file |
| `<leader>ts` | Test suite |
| `<leader>tl` | Test last |
| `<leader>tv` | Visit test file |

### Git
| Key | Action |
|-----|--------|
| `<leader>gs` | Git status |
| `<leader>gc` | Git commit |
| `<leader>gp` | Git push |
| `<leader>gl` | Git pull |
| `<leader>gb` | Git blame |
| `]h` / `[h` | Next/Previous hunk |
| `<leader>hs` | Stage hunk |
| `<leader>hr` | Reset hunk |
| `<leader>hp` | Preview hunk |

### Debugging
| Key | Action |
|-----|--------|
| `<leader>db` | Toggle breakpoint |
| `<leader>dc` | Continue debugging |
| `<leader>di` | Step into |
| `<leader>do` | Step over |
| `<leader>du` | Toggle debug UI |

### File Management
| Key | Action |
|-----|--------|
| `-` | Open file explorer (Oil) |
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `<leader>Q` | Quit all |

### Splits & Tabs
| Key | Action |
|-----|--------|
| `<leader>sv` | Vertical split |
| `<leader>sh` | Horizontal split |
| `<leader>se` | Equal splits |
| `<leader>sx` | Close split |
| `<leader>to` | New tab |
| `<leader>tx` | Close tab |

### Other Utilities
| Key | Action |
|-----|--------|
| `<leader>h` | Clear search highlight |
| `<leader>s` | Replace word under cursor |
| `<leader>mp` | Format file (Prettier/Rubocop) |
| `<leader>xx` | Toggle Trouble diagnostics |
| `<leader>rr` | Run HTTP request |

## 🛠️ Commands

### Rails
- `:Rails` - Rails navigation menu
- `:Rake` - Run rake tasks
- `:Generate` - Rails generators

### Database
- `:DBUI` - Open database UI
- `:DB <query>` - Execute SQL query

### HTTP Testing
- Create `.http` files and use `<leader>rr` to execute requests

### Plugin Management
- `:Lazy` - Open Lazy plugin manager
- `:Mason` - Manage LSP servers

## 🎨 Features

### Auto-completion
- Context-aware completions for all languages
- Snippet support with LuaSnip
- Database completions in SQL files

### Formatting & Linting
- **Ruby**: Rubocop
- **JS/TS**: Prettier, ESLint
- **CSS**: Prettier, Stylelint
- **Format on save** enabled by default

### UI Enhancements
- **Theme**: Catppuccin
- **Status Line**: Lualine with git info
- **Buffer Line**: Tabbed buffer display
- **Dashboard**: Custom startup screen
- **Notifications**: Pretty notification popups
- **Which-key**: Keymap hints

### Git Integration
- Gitsigns for inline git status
- Fugitive for advanced git operations
- GitHub integration with vim-rhubarb

### File Navigation
- **Telescope**: Fuzzy finding for files, text, symbols
- **Oil**: File explorer as buffer
- **Harpoon**: Quick file marking and navigation

## 🔧 Required System Dependencies

Install these for full functionality:
```bash
# macOS
brew install ripgrep fd fzf jq tidy-html5

# Node.js tools (via npm)
npm install -g typescript typescript-language-server
npm install -g eslint prettier
npm install -g @tailwindcss/language-server
npm install -g vscode-langservers-extracted
npm install -g emmet-ls

# Ruby tools (via gem)
gem install rubocop solargraph
```

## 📝 Configuration Files

### For Projects
Create these in your project root:

`.prettierrc`:
```json
{
  "semi": false,
  "singleQuote": true,
  "tabWidth": 2
}
```

`.rubocop.yml`:
```yaml
inherit_gem:
  rubocop-rails-omakase: rubocop.yml
```

## 🚦 Getting Started

1. Open Neovim - plugins will auto-install via Lazy
2. Run `:Mason` to verify LSP servers are installed
3. Run `:checkhealth` to verify setup
4. Open a Rails project and start coding!

## 💡 Tips

- Use `:Lazy` to update plugins
- Use `:Mason` to update language servers
- Check `:LspInfo` to verify LSP is running
- Use `:TodoLocList` to see all TODOs in project
- Database URLs can be added to `~/.config/nvim/db_connections.vim`

## 🔄 Maintenance

- **Update plugins**: `:Lazy update`
- **Update LSP servers**: `:MasonUpdate`
- **Clean unused plugins**: `:Lazy clean`
- **Sync plugins**: `:Lazy sync`

## 📚 Plugin Categories

### Essential
- lazy.nvim, nvim-lspconfig, nvim-treesitter, telescope, nvim-cmp

### Rails Development
- vim-rails, vim-bundler, vim-test, significant.nvim

### JavaScript/TypeScript
- typescript-tools.nvim, nvim-ts-autotag, package-info.nvim

### Productivity
- gitsigns, fugitive, which-key, todo-comments, trouble

### UI/UX
- catppuccin, lualine, bufferline, alpha-nvim, noice, nvim-notify

### Database
- vim-dadbod, vim-dadbod-ui, vim-dadbod-completion

### Debugging
- nvim-dap, nvim-dap-ui, nvim-dap-ruby

### DevOps
- nvim-docker, yaml-companion, dotenv.nvim

## 🆘 Troubleshooting

If LSP isn't working:
1. Run `:LspInfo` to check status
2. Run `:Mason` and install missing servers
3. Check `:checkhealth` for issues

If Treesitter highlighting is broken:
1. Run `:TSUpdate` to update parsers
2. Run `:TSInstall <language>` for missing languages

If plugins aren't loading:
1. Run `:Lazy restore` to restore from lock file
2. Delete `~/.local/share/nvim` and restart Neovim