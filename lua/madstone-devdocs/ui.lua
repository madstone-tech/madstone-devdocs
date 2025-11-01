-- UI components for dedoc plugin
local M = {}

-- Create floating window
function M.create_float(opts)
  opts = opts or {}
  local config = require("madstone-devdocs.config").options.float

  -- Calculate dimensions
  local width = opts.width or math.floor(vim.o.columns * (config.width or 0.8))
  local height = opts.height or math.floor(vim.o.lines * (config.height or 0.85))

  -- Calculate position
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  -- Create buffer
  local buf = vim.api.nvim_create_buf(false, true)

  -- Set buffer options
  vim.api.nvim_buf_set_option(buf, "bufhidden", "wipe")
  vim.api.nvim_buf_set_option(buf, "filetype", "dedoc")
  vim.api.nvim_buf_set_option(buf, "modifiable", false)

  -- Window options
  local win_opts = {
    relative = opts.relative or config.relative,
    width = width,
    height = height,
    row = row,
    col = col,
    border = opts.border or config.border,
    style = "minimal",
    title = opts.title or config.title,
    title_pos = opts.title_pos or config.title_pos,
  }

  -- Create window
  local win = vim.api.nvim_open_win(buf, true, win_opts)

  -- Set window options
  vim.api.nvim_win_set_option(win, "wrap", true)
  vim.api.nvim_win_set_option(win, "linebreak", true)
  vim.api.nvim_win_set_option(win, "cursorline", true)

  return buf, win
end

-- Set buffer content
function M.set_buffer_content(buf, content, opts)
  opts = opts or {}

  -- Split content into lines
  local lines = vim.split(content, "\n", { plain = true })

  -- Set buffer as modifiable
  vim.api.nvim_buf_set_option(buf, "modifiable", true)

  -- Set lines
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  -- Set buffer as non-modifiable
  vim.api.nvim_buf_set_option(buf, "modifiable", false)

  -- Optional: set cursor position
  if opts.line then
    vim.api.nvim_win_set_cursor(0, { opts.line, 0 })
  end
end

-- Display content in floating window
function M.show_float(content, opts)
  opts = opts or {}

  local buf, win = M.create_float(opts)

  -- Set content
  M.set_buffer_content(buf, content, opts)

  -- Set keymaps
  M.set_float_keymaps(buf)

  -- Apply syntax highlighting if needed
  if opts.syntax then
    vim.api.nvim_buf_set_option(buf, "syntax", opts.syntax)
  end

  return buf, win
end

-- Set keymaps for float window
function M.set_float_keymaps(buf)
  local opts = { noremap = true, silent = true, buffer = buf }

  -- Close window
  vim.keymap.set("n", "q", "<cmd>close<cr>", opts)
  vim.keymap.set("n", "<Esc>", "<cmd>close<cr>", opts)

  -- Navigation
  vim.keymap.set("n", "<C-d>", "<C-d>zz", opts)
  vim.keymap.set("n", "<C-u>", "<C-u>zz", opts)

  -- Copy content
  vim.keymap.set("n", "y", function()
    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    local content = table.concat(lines, "\n")
    vim.fn.setreg("+", content)
    vim.notify("Content copied to clipboard", vim.log.levels.INFO)
  end, opts)
end

-- Create preview window for Telescope
function M.create_previewer()
  local previewers = require("telescope.previewers")
  local commands = require("madstone-devdocs.commands")

  return previewers.new_buffer_previewer({
    title = "Dedoc Preview",
    define_preview = function(self, entry)
      if not entry.docset or not entry.path then
        return
      end

      -- Get content
      local content = commands.open(entry.docset, entry.path, {
        silent = true,
        columns = vim.api.nvim_win_get_width(self.state.winid) - 4,
      })

      if content then
        local lines = vim.split(content, "\n", { plain = true })
        vim.api.nvim_buf_set_lines(self.state.bufnr, 0, -1, false, lines)
        vim.api.nvim_buf_set_option(self.state.bufnr, "filetype", "dedoc")
      end
    end,
  })
end

-- Show loading indicator
function M.show_loading(message)
  message = message or "Loading..."
  local buf, win = M.create_float({
    width = 40,
    height = 3,
    title = " Loading ",
  })

  vim.api.nvim_buf_set_option(buf, "modifiable", true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "", "  " .. message, "" })
  vim.api.nvim_buf_set_option(buf, "modifiable", false)

  return buf, win
end

return M
