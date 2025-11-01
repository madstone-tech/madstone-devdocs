-- Telescope integration for dedoc
local M = {}

local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local conf = require("telescope.config").values
local actions = require("telescope.actions")
local action_state = require("telescope.actions.state")
local entry_display = require("telescope.pickers.entry_display")

local commands = require("madstone-devdocs.commands")
local ui = require("madstone-devdocs.ui")
local utils = require("madstone-devdocs.utils")
local config = require("madstone-devdocs.config")

-- Search in a specific docset
function M.search_docset(docset, query, opts)
  opts = opts or {}

  -- If no docset, ask user to select one
  if not docset then
    M.select_docset(function(selected_docset)
      if selected_docset then
        M.search_docset(selected_docset, query, opts)
      end
    end)
    return
  end

  -- Check if docset exists locally
  if not commands.docset_exists(docset) then
    utils.notify("Docset '" .. docset .. "' is not installed. Download it first.", vim.log.levels.WARN)
    return
  end

  -- Get search query if not provided
  if not query or query == "" then
    if opts.use_selection then
      query = utils.get_visual_selection()
    elseif opts.use_word then
      query = utils.get_current_word()
    else
      vim.ui.input({ prompt = "Search in " .. docset .. ": " }, function(input)
        if input and input ~= "" then
          M.search_docset(docset, input, opts)
        end
      end)
      return
    end
  end

  -- Perform search
  local results = commands.search(docset, query, {
    ignore_case = opts.ignore_case,
    precise = opts.precise,
    whole = opts.whole,
  })

  if not results or #results == 0 then
    utils.notify("No results found for: " .. query, vim.log.levels.WARN)
    return
  end

  -- Create picker
  pickers
    .new(opts, {
      prompt_title = "Dedoc: " .. docset .. " - " .. query,
      finder = finders.new_table({
        results = results,
        entry_maker = function(entry)
          return {
            value = entry,
            display = entry.display,
            ordinal = entry.path,
            path = entry.path,
            docset = docset,
          }
        end,
      }),
      sorter = conf.generic_sorter(opts),
      previewer = config.options.telescope_preview and ui.create_previewer() or nil,
      attach_mappings = function(prompt_bufnr)
        actions.select_default:replace(function()
          actions.close(prompt_bufnr)
          local selection = action_state.get_selected_entry()
          if selection then
            M.open_page(selection.docset, selection.path)
          end
        end)
        return true
      end,
    })
    :find()
end

-- Open a page in float window
function M.open_page(docset, path, opts)
  opts = opts or {}

  local content = commands.open(docset, path, {
    ignore_fragment = opts.ignore_fragment,
    columns = opts.columns,
  })

  if content then
    ui.show_float(content, {
      title = " " .. docset .. ": " .. path .. " ",
    })
  end
end

-- List and manage docsets
function M.manage_docsets(opts)
  opts = opts or {}

  -- Get all docsets
  local all_docsets = commands.list({ all = opts.all })

  if not all_docsets or #all_docsets == 0 then
    utils.notify("No docsets available. Run :DedocFetch first.", vim.log.levels.WARN)
    return
  end

  -- Create displayer
  local displayer = entry_display.create({
    separator = " ",
    items = {
      { width = 4 },
      { remaining = true },
    },
  })

  -- Create picker
  pickers
    .new(opts, {
      prompt_title = "Dedoc: Manage Docsets",
      finder = finders.new_table({
        results = all_docsets,
        entry_maker = function(entry)
          return {
            value = entry,
            display = function(e)
              return displayer({
                { e.value.downloaded and "" or "", "DiagnosticOk" },
                { e.value.name },
              })
            end,
            ordinal = entry.name,
            name = entry.name,
            downloaded = entry.downloaded,
          }
        end,
      }),
      sorter = conf.generic_sorter(opts),
      attach_mappings = function(prompt_bufnr, map)
        -- Download docset on <CR>
        actions.select_default:replace(function()
          local selection = action_state.get_selected_entry()
          if selection then
            if selection.downloaded then
              -- Open search in this docset
              actions.close(prompt_bufnr)
              M.search_docset(selection.name)
            else
              -- Download docset
              actions.close(prompt_bufnr)
              commands.download(selection.name)
            end
          end
        end)

        -- Remove docset on <C-x>
        map("i", "<C-x>", function()
          local selection = action_state.get_selected_entry()
          if selection and selection.downloaded then
            vim.ui.input({
              prompt = "Remove '" .. selection.name .. "'? (y/n): ",
            }, function(input)
              if input and input:lower() == "y" then
                commands.remove(selection.name)
                -- Refresh picker
                actions.close(prompt_bufnr)
                M.manage_docsets(opts)
              end
            end)
          end
        end)

        -- Download/update docset on <C-d>
        map("i", "<C-d>", function()
          local selection = action_state.get_selected_entry()
          if selection then
            actions.close(prompt_bufnr)
            commands.download(selection.name, true)
          end
        end)

        return true
      end,
    })
    :find()
end

-- Select a docset from local docsets
function M.select_docset(callback, opts)
  opts = opts or {}

  local docsets = commands.get_local_docsets()

  if #docsets == 0 then
    utils.notify("No local docsets found. Download some first.", vim.log.levels.WARN)
    return
  end

  pickers
    .new(opts, {
      prompt_title = "Select Docset",
      finder = finders.new_table({
        results = docsets,
      }),
      sorter = conf.generic_sorter(opts),
      attach_mappings = function(prompt_bufnr)
        actions.select_default:replace(function()
          actions.close(prompt_bufnr)
          local selection = action_state.get_selected_entry()
          if selection and callback then
            callback(selection.value)
          end
        end)
        return true
      end,
    })
    :find()
end

-- Search across all local docsets
function M.search_all(query, opts)
  opts = opts or {}

  -- Get search query if not provided
  if not query or query == "" then
    if opts.use_selection then
      query = utils.get_visual_selection()
    elseif opts.use_word then
      query = utils.get_current_word()
    else
      vim.ui.input({ prompt = "Search all docsets: " }, function(input)
        if input and input ~= "" then
          M.search_all(input, opts)
        end
      end)
      return
    end
  end

  -- Get all local docsets
  local docsets = commands.get_local_docsets()

  if #docsets == 0 then
    utils.notify("No local docsets found.", vim.log.levels.WARN)
    return
  end

  -- Search in all docsets
  local all_results = {}
  for _, docset in ipairs(docsets) do
    local results = commands.search(docset, query, {
      ignore_case = opts.ignore_case,
      precise = opts.precise,
    })

    if results then
      for _, result in ipairs(results) do
        table.insert(all_results, {
          docset = docset,
          path = result.path,
          display = "[" .. docset .. "] " .. result.path,
        })
      end
    end
  end

  if #all_results == 0 then
    utils.notify("No results found for: " .. query, vim.log.levels.WARN)
    return
  end

  -- Create picker
  pickers
    .new(opts, {
      prompt_title = "Dedoc: All Docsets - " .. query,
      finder = finders.new_table({
        results = all_results,
        entry_maker = function(entry)
          return {
            value = entry,
            display = entry.display,
            ordinal = entry.display,
            path = entry.path,
            docset = entry.docset,
          }
        end,
      }),
      sorter = conf.generic_sorter(opts),
      previewer = config.options.telescope_preview and ui.create_previewer() or nil,
      attach_mappings = function(prompt_bufnr)
        actions.select_default:replace(function()
          actions.close(prompt_bufnr)
          local selection = action_state.get_selected_entry()
          if selection then
            M.open_page(selection.docset, selection.path)
          end
        end)
        return true
      end,
    })
    :find()
end

return M
