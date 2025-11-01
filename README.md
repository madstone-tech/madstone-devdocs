# madstone-devdocs.nvim

> Neovim plugin for offline DevDocs documentation with Telescope integration

[![GitHub release](https://img.shields.io/github/v/release/madstone-tech/madstone-devdocs)](https://github.com/madstone-tech/madstone-devdocs/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A comprehensive Neovim plugin that integrates [dedoc](https://github.com/toiletbril/dedoc) for seamless offline access to [DevDocs](https://devdocs.io/) documentation.

## ✨ Features

- 🔍 **Fuzzy Search** - Search through 1,000+ DevDocs documentation sets using Telescope
- 🎯 **Smart Detection** - Automatically detects docset based on current file's filetype  
- 📦 **Easy Management** - Install, update, and remove docsets directly from Neovim
- 🎨 **Beautiful UI** - Floating windows with syntax highlighting for documentation
- 📚 **Offline Access** - All documentation available locally, no internet required
- ⌨️  **Vim Help** - Complete `:help madstone-devdocs` documentation
- 🚀 **Fast** - Lazy loading with zero startup cost

## 📦 Requirements

- Neovim 0.8.0 or later
- [dedoc](https://github.com/toiletbril/dedoc) CLI tool (install with: `cargo install dedoc`)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [plenary.nvim](https://github.com/nvim-lua/plenary.nvim)

## 📥 Installation

### lazy.nvim

```lua
{
  "madstone-tech/madstone-devdocs",
  dependencies = {
    "nvim-telescope/telescope.nvim",
    "nvim-lua/plenary.nvim",
  },
  cmd = {
    "MadstoneDevdocsFetch",
    "MadstoneDevdocsList",
    "MadstoneDevdocsSearch",
    "MadstoneDevdocsSearchAll",
  },
  keys = {
    { "<leader>sd", desc = "Search DevDocs" },
    { "<leader>dl", desc = "Manage DevDocs" },
  },
  opts = {
    -- Configuration options (see below)
  },
}
```

## 🚀 Quick Start

1. **Fetch the docset list:**
   ```vim
   :MadstoneDevdocsFetch
   ```

2. **Browse and download docsets:**
   ```vim
   :MadstoneDevdocsList
   ```

3. **Start searching:**
   - Place cursor on any keyword
   - Press `<leader>sd`

## 📖 Documentation

Full documentation: `:help madstone-devdocs`

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details.

## 🙏 Credits

- [dedoc](https://github.com/toiletbril/dedoc) by toiletbril
- [DevDocs](https://devdocs.io/)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)

---

Made with ❤️ by [Madstone Technology](https://madstone.tech)
