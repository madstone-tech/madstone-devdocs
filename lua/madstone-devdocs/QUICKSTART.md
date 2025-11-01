# Dedoc.nvim Quick Start Guide

## 🚀 Getting Started (5 Minutes)

### Step 1: Fetch Available Docsets (30 seconds)

Open Neovim and run:
```vim
:DedocFetch
```

This downloads the list of all available documentation sets from DevDocs.

### Step 2: Download Your First Docsets (1-2 minutes)

```vim
:DedocList
```

**In the Telescope picker:**
- Use `j`/`k` or `<C-n>`/`<C-p>` to navigate
- Press `<CR>` on any docset WITHOUT the checkmark (✓) to download it
- Press `<C-d>` to force download/update

**Recommended first docsets:**
- Your primary programming language (rust, python, javascript, go, etc.)
- Web basics if you do web dev (html, css, dom)
- Tools you use frequently (git, bash, docker)

### Step 3: Try It Out! (1 minute)

1. **Open a code file** (e.g., a `.js` or `.py` file)
2. **Place cursor on a function/keyword** (e.g., `setTimeout` in JavaScript)
3. **Press `<leader>sd`** (default: `\sd` or `,sd` depending on your leader key)
4. **Browse results** in Telescope
5. **Press `<CR>`** to view documentation in a beautiful float window
6. **Press `q`** to close the documentation

### Step 4: Explore More Features

#### Search Across All Docsets
```vim
:DedocSearchAll promise
```
Or press `<leader>sda` and type your query.

#### Search Specific Text
1. **Visual select** text in your code
2. Press `<leader>sd`
3. View results for selected text

#### Choose Docset Manually
Press `<leader>sD` to pick which docset to search in.

## 📋 Common Workflows

### Workflow 1: Daily Documentation Lookup
```
1. Cursor on word → <leader>sd
2. Pick result → <CR>
3. Read docs → q to close
```

### Workflow 2: Learning New Library
```
1. :DedocList → Download library docset
2. :DedocSearch <library> → Browse documentation
3. <leader>sd → Quick lookups while coding
```

### Workflow 3: Cross-Language Search
```
1. <leader>sda → Search all docsets
2. Type "async" → See async in JS, Python, Rust, etc.
3. <CR> → View specific implementation
```

## ⌨️ Essential Keymaps

| Keymap | Action |
|--------|--------|
| `<leader>sd` | Search word under cursor |
| `<leader>sD` | Pick docset & search |
| `<leader>sda` | Search all docsets |
| `<leader>dl` | Manage docsets |

**In documentation window:**
| Key | Action |
|-----|--------|
| `q` | Close |
| `<C-d>` / `<C-u>` | Scroll |
| `y` | Copy to clipboard |

**In Telescope picker:**
| Key | Action |
|-----|--------|
| `<CR>` | Open/Download |
| `<C-d>` | Force download |
| `<C-x>` | Remove docset |
| `<Esc>` | Cancel |

## 🎯 Pro Tips

1. **Auto-completion for commands**: Type `:DedocSearch <Tab>` to see available docsets

2. **Visual selection**: Select multiple words, press `<leader>sd` for precise queries

3. **Check what's installed**: `:DedocList` shows ✓ for downloaded docsets

4. **Update regularly**: Run `:DedocFetch` monthly to get new docsets

5. **Language versions**: Some docsets have versions (e.g., `python~3.12`, `vue~3`)

6. **Fast switching**: Use `<leader>sD` to quickly switch between docsets

## 🔧 Customization

### Change Filetype Mappings

Edit `lua/plugins/dedoc.lua`:
```lua
opts = {
  filetype_map = {
    python = "python~3.13",  -- Use Python 3.13 docs
    tsx = "react",            -- TypeScript React → React docs
  },
}
```

### Adjust Float Window Size

```lua
opts = {
  float = {
    width = 0.9,   -- 90% of screen width
    height = 0.9,  -- 90% of screen height
  },
}
```

## ❓ Troubleshooting

### "No docset configured for filetype"
- Solution: Add mapping in `filetype_map` or use `<leader>sD`

### "Docset not installed"
- Solution: Run `:DedocList` and download the docset

### "No results found"
- Try a more general search term
- Use `:DedocSearchAll` to search everywhere
- Check if docset is downloaded

### "dedoc binary not found"
- Install dedoc: `cargo install dedoc`
- Verify: `which dedoc`

## 📚 Recommended Docsets by Use Case

### Web Development
- `javascript`, `typescript`, `react`, `vue~3`, `html`, `css`
- `node.js`, `express`, `dom`, `http`

### Backend Development
- `python~3.12`, `go`, `rust`, `java`
- `postgresql~16`, `redis`, `docker`

### DevOps
- `ansible`, `terraform`, `kubernetes`, `bash`
- `git`, `nginx`, `apache_http_server`

### Systems Programming
- `c`, `cpp`, `rust`, `go`
- `gnu_c`, `cmake`

### Mobile Development
- `swift`, `kotlin`, `dart`, `react_native`

### Data Science/ML
- `python~3.12`, `numpy~1.26`, `pandas~2.2`
- `matplotlib~3.8`, `scikit-learn~1.4`

## 🎓 Next Steps

1. **Download 3-5 docsets** you use regularly
2. **Practice the keymaps** for a day
3. **Explore `<leader>sda`** for discovering new APIs
4. **Customize filetype mappings** for your workflow
5. **Share with your team!**

---

**Happy coding! 📖✨**

For full documentation, see `lua/dedoc/README.md`
