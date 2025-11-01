# Dedoc.nvim

A comprehensive Neovim plugin for searching and viewing [DevDocs](https://devdocs.io/) documentation offline using [dedoc](https://github.com/toiletbril/dedoc).

## Features

- 🔍 **Telescope Integration** - Fuzzy search through documentation with live preview
- 🎯 **Smart Context Detection** - Automatically detects docset based on filetype
- 📦 **Docset Management** - Install, update, and remove docsets from Neovim
- 🎨 **Beautiful UI** - Floating windows with syntax highlighting
- ⚡ **Fast Search** - Search across all installed docsets or specific ones
- 🔑 **Intuitive Keymaps** - Quick access to documentation under cursor
- 🎭 **Visual Mode Support** - Search for visually selected text

## Prerequisites

You must have [dedoc](https://github.com/toiletbril/dedoc) installed:

```bash
cargo install dedoc
```

## Installation

Already installed! This plugin is located in your Neovim configuration.

## Configuration

The plugin is configured in `lua/plugins/dedoc.lua` with sensible defaults:

```lua
{
  -- Filetype to docset mapping
  filetype_map = {
    rust = "rust",
    python = "python~3.12",
    javascript = "javascript",
    typescript = "typescript",
    -- ... more mappings
  },

  -- Float window settings
  float = {
    width = 0.8,
    height = 0.85,
    border = "rounded",
  },

  -- Auto fetch docset list every 7 days
  auto_fetch_days = 7,

  -- Enable Telescope preview
  telescope_preview = true,
}
```

### Customizing Filetype Mappings

To add or modify filetype mappings, update the `filetype_map` in your plugin configuration:

```lua
opts = {
  filetype_map = {
    rust = "rust",
    python = "python~3.13",  -- Use specific version
    typescriptreact = "react",
    -- Add your custom mappings
  },
}
```

## Usage

### First Time Setup

1. Fetch the list of available docsets:
```vim
:DedocFetch
```

2. Browse and download docsets:
```vim
:DedocList
```
- Press `<CR>` on a docset to download it (or search if already downloaded)
- Press `<C-d>` to download/update a docset
- Press `<C-x>` to remove a downloaded docset

### Commands

| Command | Description |
|---------|-------------|
| `:DedocFetch[!]` | Fetch latest docset list (! to force) |
| `:DedocList` | Browse and manage docsets |
| `:DedocSearch <docset> [query]` | Search in specific docset |
| `:DedocSearchAll [query]` | Search across all installed docsets |
| `:DedocSearchWord` | Search word under cursor in detected docset |
| `:DedocDownload <docset>` | Download a docset |
| `:DedocRemove <docset>` | Remove a docset |
| `:DedocOpen <docset> <path>` | Open specific documentation page |

### Keymaps

| Keymap | Mode | Description |
|--------|------|-------------|
| `<leader>sd` | Normal | Search word under cursor in detected docset |
| `<leader>sd` | Visual | Search selected text in detected docset |
| `<leader>sD` | Normal | Search in any docset (opens picker) |
| `<leader>sda` | Normal | Search across all installed docsets |
| `<leader>dl` | Normal | List and manage docsets |

### Float Window Navigation

When viewing documentation in a float window:

| Key | Action |
|-----|--------|
| `q` or `<Esc>` | Close window |
| `<C-d>` | Scroll down half page |
| `<C-u>` | Scroll up half page |
| `y` | Copy entire content to clipboard |

## Workflow Examples

### Quick Documentation Lookup

1. Place cursor on a word (e.g., `BufReader` in a Rust file)
2. Press `<leader>sd`
3. Browse results in Telescope
4. Press `<CR>` to view full documentation

### Search Across Languages

1. Press `<leader>sda`
2. Enter search term (e.g., "promise")
3. See results from all installed docsets (JavaScript, TypeScript, etc.)
4. Press `<CR>` to view documentation

### Download New Docsets

1. Press `<leader>dl`
2. Browse available docsets
3. Press `<CR>` on any not-yet-downloaded docset to install it
4. Wait for download to complete

### Visual Selection Search

1. Visually select text (e.g., `v` motion)
2. Press `<leader>sd`
3. View search results for selected text

## Architecture

```
lua/dedoc/
├── init.lua          # Main module and setup
├── config.lua        # Configuration management
├── commands.lua      # Dedoc CLI command execution
├── ui.lua            # Float windows and UI components
├── telescope.lua     # Telescope pickers and integration
└── utils.lua         # Utility functions
```

## Advanced Configuration

### Disable Auto-fetch

```lua
opts = {
  auto_fetch_days = 0,  -- Disable automatic fetching
}
```

### Custom Float Window Size

```lua
opts = {
  float = {
    width = 0.9,
    height = 0.9,
    border = "double",
    title = " 📚 Docs ",
  },
}
```

### Disable Telescope Preview

```lua
opts = {
  telescope_preview = false,  -- Disable preview for faster search
}
```

### Set Fixed Column Width

```lua
opts = {
  columns = 120,  -- Fixed width instead of auto-detection
  line_numbers = true,  -- Show line numbers
}
```

## Troubleshooting

### Dedoc Not Found

Ensure dedoc is installed and in your PATH:
```bash
which dedoc
# Should output: /path/to/dedoc
```

### No Docsets Available

Run `:DedocFetch` to fetch the latest docset list from DevDocs.

### Docset Not Detected for Filetype

Check your filetype:
```vim
:set filetype?
```

Then add a mapping in your configuration:
```lua
opts = {
  filetype_map = {
    yourfiletype = "appropriate-docset",
  },
}
```

### Search Returns No Results

1. Ensure the docset is downloaded: `:DedocList`
2. Check the search query - try making it more general
3. Use `:DedocSearchAll` to search across all docsets

## Tips

- Use `<leader>sD` to explore docsets when unsure which one to use
- The plugin auto-fetches docset lists weekly by default
- Search is case-insensitive by default for better results
- Visual mode search is great for multi-word queries
- Use `:DedocList` to see which docsets are already downloaded (marked with ✓)

## Integration with Other Plugins

This plugin integrates seamlessly with:
- **Telescope** - For fuzzy finding and previews
- **Snacks.nvim** - For notifications (if available)
- **LazyVim** - Follows LazyVim conventions

## License

This plugin is part of your personal Neovim configuration.

## Credits

- [dedoc](https://github.com/toiletbril/dedoc) by toiletbril - The underlying CLI tool
- [DevDocs](https://devdocs.io/) - Documentation source
