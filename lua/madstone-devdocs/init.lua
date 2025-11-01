-- Main module for dedoc plugin
local M = {}

local config = require("madstone-devdocs.config")
local commands = require("madstone-devdocs.commands")
local telescope = require("madstone-devdocs.telescope")
local utils = require("madstone-devdocs.utils")

-- Setup function
function M.setup(opts)
  -- Setup configuration
  if not config.setup(opts) then
    return
  end

  -- Auto-fetch if needed
  if config.options.auto_fetch_days > 0 then
    M.auto_fetch()
  end

  -- Setup commands
  M.setup_commands()

  -- Setup filetype detection
  M.setup_filetype()
end

-- Auto-fetch docset list if old
function M.auto_fetch()
  local cache_file = utils.get_cache_file("last_fetch")

  if utils.is_cache_old(cache_file, config.options.auto_fetch_days) then
    vim.schedule(function()
      local success = commands.fetch()
      if success then
        utils.write_file(cache_file, tostring(os.time()))
      end
    end)
  end
end

-- Setup user commands
function M.setup_commands()
  -- Fetch docset list
  vim.api.nvim_create_user_command("DedocFetch", function(opts)
    local force = opts.bang
    commands.fetch(force)
  end, {
    bang = true,
    desc = "Fetch dedoc docset list",
  })

  -- List and manage docsets
  vim.api.nvim_create_user_command("DedocList", function(opts)
    telescope.manage_docsets(require("telescope.themes").get_dropdown({}))
  end, {
    desc = "List and manage dedoc docsets",
  })

  -- Search in docset
  vim.api.nvim_create_user_command("DedocSearch", function(opts)
    local args = vim.split(opts.args, "%s+")
    local docset = args[1]
    local query = table.concat(vim.list_slice(args, 2), " ")

    if query == "" then
      query = nil
    end

    telescope.search_docset(docset, query, require("telescope.themes").get_ivy({}))
  end, {
    nargs = "*",
    desc = "Search dedoc in specific docset",
    complete = function()
      return commands.get_local_docsets()
    end,
  })

  -- Search all docsets
  vim.api.nvim_create_user_command("DedocSearchAll", function(opts)
    telescope.search_all(opts.args ~= "" and opts.args or nil, require("telescope.themes").get_ivy({}))
  end, {
    nargs = "?",
    desc = "Search all dedoc docsets",
  })

  -- Search word under cursor in detected docset
  vim.api.nvim_create_user_command("DedocSearchWord", function()
    M.search_word()
  end, {
    desc = "Search word under cursor in detected docset",
  })

  -- Download docset
  vim.api.nvim_create_user_command("DedocDownload", function(opts)
    local docset = opts.args
    if docset == "" then
      utils.notify("Please specify a docset to download", vim.log.levels.ERROR)
      return
    end
    commands.download(docset, opts.bang)
  end, {
    nargs = 1,
    bang = true,
    desc = "Download dedoc docset",
    complete = function()
      local docsets = commands.list({ non_local = true })
      if not docsets then
        return {}
      end
      local names = {}
      for _, ds in ipairs(docsets) do
        table.insert(names, ds.name)
      end
      return names
    end,
  })

  -- Remove docset
  vim.api.nvim_create_user_command("DedocRemove", function(opts)
    local docset = opts.args
    if docset == "" then
      utils.notify("Please specify a docset to remove", vim.log.levels.ERROR)
      return
    end
    commands.remove(docset)
  end, {
    nargs = 1,
    desc = "Remove dedoc docset",
    complete = function()
      return commands.get_local_docsets()
    end,
  })

  -- Open page directly
  vim.api.nvim_create_user_command("DedocOpen", function(opts)
    local args = vim.split(opts.args, "%s+", { trimempty = true })
    if #args < 2 then
      utils.notify("Usage: DedocOpen <docset> <path>", vim.log.levels.ERROR)
      return
    end

    local docset = args[1]
    local path = table.concat(vim.list_slice(args, 2), " ")

    telescope.open_page(docset, path)
  end, {
    nargs = "+",
    desc = "Open dedoc page",
  })

  -- Debug command to check filetype detection
  vim.api.nvim_create_user_command("DedocDebug", function()
    local ft = vim.bo.filetype
    local docset = config.get_docset_for_filetype()
    local exists = docset and commands.docset_exists(docset) or false
    
    print("=== Dedoc Debug Info ===")
    print("Buffer filetype: " .. (ft ~= "" and ft or "(empty)"))
    print("Detected docset: " .. (docset or "(none)"))
    print("Docset installed: " .. tostring(exists))
    
    if not docset then
      print("\nAvailable filetype mappings:")
      for filetype, ds in pairs(config.options.filetype_map) do
        print("  " .. filetype .. " → " .. ds)
      end
    end
  end, {
    desc = "Debug dedoc filetype detection",
  })
end

-- Setup filetype-based features
function M.setup_filetype()
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
      local docset = config.get_docset_for_filetype()
      if docset and commands.docset_exists(docset) then
        -- Add buffer-local keymap for K (optional, can be disabled)
        -- vim.keymap.set("n", "K", function()
        --   M.search_word()
        -- end, { buffer = true, desc = "Search in dedoc" })
      end
    end,
  })
end

-- Search word under cursor in detected docset
function M.search_word(opts)
  opts = opts or {}

  -- Get docset for current filetype
  local docset = config.get_docset_for_filetype()

  if not docset then
    local ft = vim.bo.filetype
    if ft == "" then
      utils.notify("Buffer has no filetype set. Opening docset selector...", vim.log.levels.INFO)
    else
      utils.notify(
        "No docset configured for filetype: " .. ft .. ". Opening docset selector...",
        vim.log.levels.INFO
      )
    end
    -- Fallback to docset selection
    telescope.select_docset(function(selected_docset)
      if selected_docset then
        telescope.search_docset(selected_docset, nil, vim.tbl_extend("force", opts, { use_word = true }))
      end
    end)
    return
  end

  -- Check if docset is installed
  if not commands.docset_exists(docset) then
    utils.notify(
      "Docset '" .. docset .. "' for " .. vim.bo.filetype .. " is not installed.",
      vim.log.levels.WARN
    )
    return
  end

  -- Search for word under cursor
  telescope.search_docset(docset, nil, vim.tbl_extend("force", opts, { use_word = true }))
end

-- Expose submodules
M.commands = commands
M.telescope = telescope
M.config = config
M.utils = utils

return M
