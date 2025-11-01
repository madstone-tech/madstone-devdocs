-- Utility functions for dedoc plugin
local M = {}

-- Notify wrapper
function M.notify(msg, level)
  local config = require("madstone-devdocs.config")
  if config.options.notifications then
    vim.notify(msg, level or vim.log.levels.INFO)
  end
end

-- Strip ANSI color codes from string
function M.strip_ansi_codes(str)
  if not str then return str end
  -- Remove ANSI escape sequences
  return str:gsub("\27%[[0-9;]*m", "")
end

-- Get word under cursor or visual selection
function M.get_visual_selection()
  local mode = vim.fn.mode()
  if mode == "v" or mode == "V" or mode == "" then
    -- Visual mode - get selection
    vim.cmd('noau normal! "vy"')
    local text = vim.fn.getreg("v")
    vim.fn.setreg("v", {})
    return text
  else
    -- Normal mode - get word under cursor
    return vim.fn.expand("<cword>")
  end
end

-- Get current word under cursor
function M.get_current_word()
  return vim.fn.expand("<cword>")
end

-- Parse dedoc search output
function M.parse_search_results(output)
  local results = {}
  local current_section = nil
  
  -- Strip any ANSI color codes first
  output = M.strip_ansi_codes(output)

  for line in output:gmatch("[^\r\n]+") do
    -- Skip empty lines and search header
    if line:match("^%s*$") or line:match("^Searching for") then
      goto continue
    end

    -- Detect section headers (e.g., "Exact matches in `docset`:")
    if line:match("^Exact matches") or line:match("^Other matches") then
      current_section = line
      goto continue
    end

    -- Parse numbered result lines (format: "   1  path/to/page")
    -- This handles both direct results and indented fragment results
    local num, path = line:match("^%s*(%d+)%s+(.+)$")
    if num and path then
      table.insert(results, {
        num = tonumber(num),
        path = vim.trim(path),
        section = current_section or "Results",
        display = vim.trim(path),
      })
    end

    ::continue::
  end

  return results
end

-- Parse dedoc list output
function M.parse_docset_list(output, show_downloaded)
  local docsets = {}
  
  -- Strip any ANSI color codes first
  output = M.strip_ansi_codes(output)

  for line in output:gmatch("[^\r\n]+") do
    if line:match("^%s*$") then
      goto continue
    end

    -- Parse with [downloaded] marker
    local downloaded = false
    local name = line

    if show_downloaded then
      local doc_name, marker = line:match("^([^%[]+)%s*(%[downloaded%])")
      if marker then
        downloaded = true
        name = vim.trim(doc_name)
      else
        name = vim.trim(line)
      end
    else
      name = vim.trim(line)
    end

    table.insert(docsets, {
      name = name,
      downloaded = downloaded,
      display = downloaded and name .. " [downloaded]" or name,
    })

    ::continue::
  end

  return docsets
end

-- Calculate dynamic column width
function M.get_column_width()
  local config = require("madstone-devdocs.config")
  if config.options.columns > 0 then
    return config.options.columns
  end

  -- Use 80% of editor width
  local width = vim.o.columns
  return math.floor(width * 0.8)
end

-- Escape special characters for shell
function M.escape_shell_arg(arg)
  -- Simple escaping - wrap in single quotes and escape single quotes
  return "'" .. arg:gsub("'", "'\\''") .. "'"
end

-- Check if dedoc is available
function M.check_dedoc()
  local config = require("madstone-devdocs.config")
  if vim.fn.executable(config.options.dedoc_path) ~= 1 then
    M.notify("dedoc binary not found. Please install it with: cargo install dedoc", vim.log.levels.ERROR)
    return false
  end
  return true
end

-- Get cache file path
function M.get_cache_file(name)
  local config = require("madstone-devdocs.config")
  return config.options.cache_dir .. "/" .. name
end

-- Check if file exists
function M.file_exists(path)
  local stat = vim.loop.fs_stat(path)
  return stat and stat.type == "file"
end

-- Check if cache is older than N days
function M.is_cache_old(cache_file, days)
  if not M.file_exists(cache_file) then
    return true
  end

  local stat = vim.loop.fs_stat(cache_file)
  if not stat then
    return true
  end

  local age = os.time() - stat.mtime.sec
  local days_old = age / (60 * 60 * 24)

  return days_old > days
end

-- Read file contents
function M.read_file(path)
  local file = io.open(path, "r")
  if not file then
    return nil
  end
  local content = file:read("*a")
  file:close()
  return content
end

-- Write file contents
function M.write_file(path, content)
  local file = io.open(path, "w")
  if not file then
    return false
  end
  file:write(content)
  file:close()
  return true
end

return M
