-- Configuration for dedoc plugin
local M = {}

-- Default configuration
M.defaults = {
  -- Filetype to docset mapping
  filetype_map = {
    rust = "rust",
    python = "python~3.12",
    javascript = "javascript",
    typescript = "typescript",
    javascriptreact = "react",
    typescriptreact = "react",
    go = "go",
    lua = "lua~5.4",
    html = "html",
    css = "css",
    scss = "css",
    vue = "vue~3",
    svelte = "svelte",
    angular = "angular",
    c = "c",
    cpp = "cpp",
    java = "openjdk~21",
    ruby = "ruby~3.3",
    php = "php",
    elixir = "elixir~1.16",
    kotlin = "kotlin",
    swift = "swift",
    dart = "dart",
    haskell = "haskell",
    clojure = "clojure",
    sql = "postgresql~16",
    sh = "bash",
    bash = "bash",
    zsh = "bash",
    vim = "vim",
    markdown = "markdown",
    yaml = "ansible",
    dockerfile = "docker",
  },

  -- Float window settings
  float = {
    relative = "editor",
    width = 0.8,
    height = 0.85,
    border = "rounded",
    title = " Dedoc ",
    title_pos = "center",
  },

  -- Auto fetch on startup if older than N days (0 to disable)
  auto_fetch_days = 7,

  -- Telescope preview
  telescope_preview = true,

  -- Column width for dedoc output (0 for auto)
  columns = 0,

  -- Show line numbers in output
  line_numbers = false,

  -- Dedoc binary path (auto-detect if nil)
  dedoc_path = nil,

  -- Cache directory (uses vim.fn.stdpath("cache") .. "/dedoc" if nil)
  cache_dir = nil,

  -- Enable notifications
  notifications = true,
}

-- Current configuration
M.options = {}

-- Setup function
function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", {}, M.defaults, opts or {})

  -- Auto-detect dedoc binary
  if not M.options.dedoc_path then
    M.options.dedoc_path = vim.fn.exepath("dedoc")
    if M.options.dedoc_path == "" then
      vim.notify("dedoc binary not found in PATH", vim.log.levels.ERROR)
      return false
    end
  end

  -- Set cache directory
  if not M.options.cache_dir then
    M.options.cache_dir = vim.fn.stdpath("cache") .. "/dedoc"
  end

  -- Create cache directory
  vim.fn.mkdir(M.options.cache_dir, "p")

  return true
end

-- Get docset for current buffer
function M.get_docset_for_filetype(ft)
  ft = ft or vim.bo.filetype
  return M.options.filetype_map[ft]
end

-- Add custom filetype mapping
function M.add_filetype_map(filetype, docset)
  M.options.filetype_map[filetype] = docset
end

return M
