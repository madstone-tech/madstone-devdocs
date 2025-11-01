# Dedoc.nvim Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [1.0.3] - 2025-10-31

### Fixed

#### Display Issues
- **Fixed ANSI color codes in float window** - Raw escape sequences no longer visible
  - Strip ANSI codes from documentation content before display
  - Clean, readable text in float windows
  - Preserves formatting without escape sequence artifacts

### Added

#### Diagnostic Tools
- **`:DedocDebug` command** - Troubleshoot filetype detection
  - Shows current buffer filetype
  - Displays detected docset
  - Indicates if docset is installed
  - Lists all available filetype mappings
- **Better error messages** - More informative notifications
  - Explains why docset selector appeared
  - Differentiates between missing filetype and missing docset
  - Changed severity from WARN to INFO for fallback behavior

## [1.0.2] - 2025-10-31

### Fixed

#### Search Functionality
- **Fixed empty search results** - Search was returning no results due to incorrect `--porcelain` flag usage
  - Removed `--porcelain` flag from search command
  - Updated parser to handle standard dedoc output format with numbering
  - Search now correctly returns all matching results
- **Fixed fetch error handling** - "Updated less than a week ago" warning now handled gracefully
  - Changed to use `ignore_errors` option
  - Shows informative message instead of error
  - Suggests using `:DedocFetch!` to force update
- **Added ANSI code stripping** - Prevents potential issues with color codes in output
  - New `strip_ansi_codes()` utility function
  - Applied to both search results and docset list parsing
  - Ensures clean parsing even with color codes

#### Improvements
- Better error messages for common scenarios
- More robust parsing of dedoc output
- Improved handling of edge cases

## [1.0.1] - 2025-10-31

### Added

#### Documentation
- **Vim Help Documentation** - Complete `:help dedoc` documentation
  - 647 lines of comprehensive help
  - 50+ searchable help tags
  - All commands, keymaps, and configuration documented
  - Lua API reference
  - Troubleshooting guide
  - Proper Vim help format with tag navigation
  - Located at `doc/dedoc.txt`
- **Help Guide** - `HELP.md` explaining how to use Vim help system

## [1.0.0] - 2025-10-31

### 🎉 Initial Release

A comprehensive Neovim plugin for integrating dedoc (DevDocs CLI) with beautiful UI and smart features.

### Added

#### Core Features
- **Smart Context Detection** - Auto-detect docset based on filetype
- **Telescope Integration** - Fuzzy search with live preview
- **Float Window Display** - Beautiful documentation viewing
- **Docset Management** - Install, update, remove docsets
- **Cross-Docset Search** - Search across all installed docsets

#### Search Modes
- Word under cursor search
- Visual selection search
- Interactive search with prompts
- Precise (grep-like) search mode
- Case-insensitive search
- Whole word matching

#### UI Components
- Floating windows with configurable size and borders
- Syntax highlighting for documentation
- Live preview in Telescope
- Progress notifications
- Copy-to-clipboard support
- Smooth scrolling with Vim keybinds

#### Commands
- `:DedocFetch[!]` - Fetch docset list
- `:DedocList` - Manage docsets
- `:DedocSearch <docset> [query]` - Search specific docset
- `:DedocSearchAll [query]` - Search all docsets
- `:DedocSearchWord` - Search word under cursor
- `:DedocDownload <docset>` - Download docset
- `:DedocRemove <docset>` - Remove docset
- `:DedocOpen <docset> <path>` - Open specific page

#### Keymaps
- `<leader>sd` - Search word/selection (Normal/Visual)
- `<leader>sD` - Pick docset and search
- `<leader>sda` - Search all docsets
- `<leader>dl` - Manage docsets
- Float window: `q`, `<Esc>`, `<C-d>`, `<C-u>`, `y`

#### Configuration
- 30+ default filetype-to-docset mappings
- Customizable float window settings
- Auto-fetch with configurable interval
- Telescope preview toggle
- Column width configuration
- Line numbers toggle
- Notification system integration

#### Documentation
- Complete README with full feature documentation
- QUICKSTART guide for 5-minute setup
- FEATURES list with all capabilities
- INSTALL guide with testing instructions
- CHANGELOG for tracking updates

#### Developer Experience
- LazyVim integration with lazy loading
- Tab completion for commands
- Comprehensive error handling
- Helpful error messages
- Non-blocking operations
- Search result caching

#### Architecture
- Modular design with 6 core modules
- `init.lua` - Main module and public API
- `config.lua` - Configuration management
- `commands.lua` - Dedoc CLI integration
- `telescope.lua` - Telescope pickers
- `ui.lua` - UI components and float windows
- `utils.lua` - Helper functions

#### Extras
- Custom syntax highlighting for dedoc output
- Test suite for validation
- Example workflows and use cases
- Performance optimizations (caching, lazy loading)

### Statistics
- **1,300+** lines of well-documented code
- **6** core modules
- **8** user commands
- **5** default keymaps
- **30+** filetype mappings
- **1,000+** available docsets
- **4** documentation guides

### Dependencies
- Required: Telescope, Plenary
- Optional: Snacks.nvim (for better notifications)
- External: dedoc CLI (`cargo install dedoc`)

## Future Enhancements

### Planned Features
- [ ] LSP integration for hover documentation
- [ ] Bookmark/favorite pages
- [ ] History of viewed pages
- [ ] Export documentation to markdown
- [ ] Custom docset creation support
- [ ] Diff between docset versions
- [ ] DAP integration for debugging
- [ ] Web UI fallback option
- [ ] Offline search index
- [ ] Multiple float window support
- [ ] Split view for documentation
- [ ] Documentation annotations

### Potential Improvements
- [ ] Async search for better performance
- [ ] Better caching strategies
- [ ] More filetype mappings
- [ ] Custom Telescope sorters
- [ ] Integration with other doc tools
- [ ] Mobile/tablet viewing support
- [ ] PDF export
- [ ] Code snippet extraction

## Versioning

This project follows [Semantic Versioning](https://semver.org/):
- **MAJOR** version for incompatible API changes
- **MINOR** version for new functionality (backwards compatible)
- **PATCH** version for bug fixes (backwards compatible)

## Contributing

To suggest features or report bugs:
1. Test the feature/bug thoroughly
2. Check existing documentation
3. Consider backwards compatibility
4. Update relevant documentation

## License

Part of your personal Neovim configuration.

---

**Built with ❤️ for Neovim power users**
