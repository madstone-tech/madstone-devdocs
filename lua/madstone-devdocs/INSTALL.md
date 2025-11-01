# Dedoc.nvim Installation & Testing Guide

## ✅ Installation Complete!

The dedoc.nvim plugin has been successfully installed in your Neovim configuration.

## 📦 What Was Installed

### Plugin Files
```
lua/dedoc/
├── init.lua          ✓ Main module
├── config.lua        ✓ Configuration management
├── commands.lua      ✓ Dedoc CLI integration
├── telescope.lua     ✓ Telescope pickers
├── ui.lua            ✓ UI components
├── utils.lua         ✓ Helper functions
├── README.md         ✓ Full documentation
├── QUICKSTART.md     ✓ Quick start guide
└── FEATURES.md       ✓ Feature list

lua/plugins/
└── dedoc.lua         ✓ LazyVim plugin spec

after/syntax/
└── dedoc.vim         ✓ Syntax highlighting
```

### Statistics
- **Total Lines**: ~1,300
- **Modules**: 6 core modules
- **Commands**: 8 user commands
- **Keymaps**: 5 default bindings
- **Documentation**: 3 comprehensive guides

## 🚀 Quick Start (5 Minutes)

### Step 1: Restart Neovim
Close and reopen Neovim to load the new plugin.

```bash
# If Neovim is open, quit and restart
:qa
nvim
```

### Step 2: Verify Installation
Check that the commands are available:

```vim
:DedocFetch
```

If you see "Fetching..." - success! The plugin is loaded.

### Step 3: Download Docsets
After fetching completes, browse and download docsets:

```vim
:DedocList
```

**Recommended first docsets:**
- For your primary language: `rust`, `python`, `javascript`, `go`, etc.
- Web basics: `html`, `css`, `dom`
- Tools: `git`, `bash`, `vim`

**In the picker:**
- Press `<CR>` to download a docset
- Press `<C-x>` to remove a docset
- Press `<Esc>` to cancel

### Step 4: Test It Out
1. Open a code file (e.g., `test.js`)
2. Type a keyword: `setTimeout`
3. Place cursor on it
4. Press `<leader>sd` (usually `\sd` or `,sd`)
5. Browse results and press `<CR>`
6. Read documentation in float window
7. Press `q` to close

## 🧪 Running Tests

We've provided a test script. Run it to verify everything works:

```bash
nvim -l /tmp/test_dedoc.lua
```

Expected output:
```
=== Dedoc.nvim Test Suite ===

1. Checking dedoc binary...
   ✓ Found: /Users/you/.cargo/bin/dedoc

2. Verifying file structure...
   ✓ lua/dedoc/init.lua
   ✓ lua/dedoc/config.lua
   ... (all files)

3. Checking documentation...
   ✓ lua/dedoc/README.md
   ... (all docs)

4. Testing dedoc CLI...
   ✓ Dedoc CLI working

5. Checking local docsets...
   ✓ Found N local docsets

=== All Tests Complete ===
```

## 📋 Verification Checklist

- [ ] Neovim restarted
- [ ] `:DedocFetch` works
- [ ] `:DedocList` shows docsets
- [ ] Downloaded at least one docset
- [ ] `<leader>sd` searches documentation
- [ ] Float window displays correctly
- [ ] `q` closes float window

## ⌨️ Testing Keymaps

Open a code file and test each keymap:

### 1. Word Under Cursor Search
```vim
" In a JavaScript file, type: setTimeout
" Place cursor on 'setTimeout'
" Press: <leader>sd
" Expected: Telescope picker with search results
```

### 2. Visual Selection Search
```vim
" Select text with: viw (or any visual selection)
" Press: <leader>sd
" Expected: Search results for selected text
```

### 3. Select Docset Manually
```vim
" Press: <leader>sD
" Expected: Docset picker appears
" Select docset and search
```

### 4. Search All Docsets
```vim
" Press: <leader>sda
" Type: async
" Expected: Results from all docsets
```

### 5. Manage Docsets
```vim
" Press: <leader>dl
" Expected: Docset management picker
```

## 🎨 Testing UI Features

### Float Window
```vim
" After opening documentation:
:DedocOpen rust std/io/struct.BufReader

" Test these keys:
" - q or <Esc>: Close window
" - <C-d>: Scroll down
" - <C-u>: Scroll up
" - y: Copy content
```

### Telescope Preview
```vim
" Search with preview enabled:
:DedocSearch rust bufreader

" Use j/k to navigate
" Preview should update in right panel
```

## 🔧 Troubleshooting

### Issue: "dedoc binary not found"
**Solution:**
```bash
# Install dedoc
cargo install dedoc

# Verify installation
which dedoc
dedoc --version
```

### Issue: "No commands available"
**Solution:**
```bash
# Restart Neovim completely
nvim

# Check if plugin loaded
:Lazy
# Look for "dedoc.nvim" in the list
```

### Issue: "No docsets available"
**Solution:**
```vim
" Fetch docset list first
:DedocFetch

" Then list docsets
:DedocList
```

### Issue: "Telescope not found"
**Solution:**
The plugin requires Telescope. It should already be in your LazyVim config.
```vim
:Lazy
# Look for "telescope.nvim"
```

### Issue: Keymap not working
**Solution:**
```vim
" Check your leader key
:echo mapleader
" Should be: \ or ,

" Try with explicit leader:
\sd   " or  ,sd
```

### Issue: No preview in Telescope
**Solution:**
Check configuration in `lua/plugins/dedoc.lua`:
```lua
opts = {
  telescope_preview = true,  -- Ensure this is true
}
```

## 📚 Next Steps

### Learn the Workflows
Read `QUICKSTART.md` for common workflows:
```vim
:e ~/.config/nvim/lua/dedoc/QUICKSTART.md
```

### Explore Features
Read `FEATURES.md` for all capabilities:
```vim
:e ~/.config/nvim/lua/dedoc/FEATURES.md
```

### Customize Configuration
Edit `lua/plugins/dedoc.lua` to:
- Add filetype mappings
- Adjust float window size
- Change keymaps
- Toggle features

### Download More Docsets
```vim
:DedocList

" Recommended by category:
" Web: javascript, typescript, react, vue, html, css
" Backend: python, go, rust, node, express
" DevOps: docker, kubernetes, ansible, bash
" Databases: postgresql, mysql, redis, mongodb
```

## 🎯 Workflow Examples to Try

### Example 1: Quick Lookup While Coding
```
1. Write code: const timeout = setTimeout(() => {}, 1000)
2. Cursor on 'setTimeout'
3. <leader>sd
4. Read docs
5. Continue coding
```

### Example 2: Learning New Library
```
1. :DedocDownload react
2. :DedocSearch react hooks
3. Browse useState, useEffect, etc.
4. <leader>sd on each hook for details
```

### Example 3: Multi-Language Development
```
1. Switch between files: main.py, script.js, main.go
2. <leader>sd works automatically for each
3. Plugin detects filetype and uses correct docset
```

## 💡 Pro Tips

1. **Use visual selection** for multi-word queries
2. **Press `<leader>sda`** to discover APIs across languages
3. **Download version-specific docs** (e.g., `python~3.13`)
4. **Copy snippets with `y`** in float window
5. **Update docsets monthly** with `:DedocList` → `<C-d>`

## 📖 Documentation Reference

| File | Purpose |
|------|---------|
| `README.md` | Complete documentation |
| `QUICKSTART.md` | 5-minute getting started |
| `FEATURES.md` | All features explained |
| `INSTALL.md` | This file |

## 🎉 Success Criteria

You've successfully installed dedoc.nvim if you can:

✅ Run `:DedocFetch` without errors
✅ See docsets in `:DedocList`
✅ Download a docset
✅ Search with `<leader>sd`
✅ View docs in float window
✅ Navigate and close with `q`

If all checkboxes are checked - congratulations! 🎊

## 🆘 Getting Help

If you encounter issues:

1. **Check documentation**: Read README.md, QUICKSTART.md, FEATURES.md
2. **Verify dedoc**: Run `dedoc --help` in terminal
3. **Check logs**: `:messages` in Neovim
4. **Test manually**: Try commands like `:DedocFetch`
5. **Review config**: Check `lua/plugins/dedoc.lua`

## 🚀 You're Ready!

The plugin is fully installed and ready to use. Enjoy your new offline documentation superpower!

**Happy coding! 📚✨**
