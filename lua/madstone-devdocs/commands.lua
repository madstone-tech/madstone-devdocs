-- Execute dedoc commands
local M = {}
local utils = require("madstone-devdocs.utils")
local config = require("madstone-devdocs.config")

-- Execute dedoc command and return output
function M.execute(args, opts)
  opts = opts or {}

  if not utils.check_dedoc() then
    return nil, "dedoc not found"
  end

  local cmd = { config.options.dedoc_path }

  -- Add force colors flag
  table.insert(cmd, "--force-colors")

  -- Add command arguments
  vim.list_extend(cmd, args)

  -- Execute command
  local output = vim.fn.system(cmd)
  local exit_code = vim.v.shell_error

  if exit_code ~= 0 and not opts.ignore_errors then
    local err = "dedoc command failed: " .. table.concat(args, " ") .. "\n" .. output
    if not opts.silent then
      utils.notify(err, vim.log.levels.ERROR)
    end
    return nil, err
  end

  return output, nil
end

-- Fetch docset list
function M.fetch(force)
  local args = { "fetch" }
  if force then
    table.insert(args, "-f")
  end

  utils.notify("Fetching docset list...")
  local output, err = M.execute(args, { ignore_errors = true })

  -- Check if it's the "updated less than a week ago" message
  if err and output and output:match("updated less than a week ago") then
    utils.notify("Docset list is recent. Use :DedocFetch! to force update.", vim.log.levels.WARN)
    return true, output -- Still return success since it's not a real error
  end

  if err then
    return false, err
  end

  utils.notify("Docset list fetched successfully", vim.log.levels.INFO)
  return true, output
end

-- List docsets
function M.list(opts)
  opts = opts or {}
  local args = { "list", "--porcelain" }

  if opts.local_only then
    table.insert(args, "--local")
  end

  if opts.non_local then
    table.insert(args, "--non-local")
  end

  if opts.all then
    table.insert(args, "--all")
  end

  if opts.search then
    table.insert(args, "--search")
    table.insert(args, opts.search)
  end

  local output, err = M.execute(args, { silent = true })
  if err then
    return nil, err
  end

  return utils.parse_docset_list(output, not opts.no_labels)
end

-- Download docset
function M.download(docset, force)
  local args = { "download", docset }
  if force then
    table.insert(args, "-f")
  end

  utils.notify("Downloading docset: " .. docset .. "...")
  local output, err = M.execute(args)

  if err then
    return false, err
  end

  utils.notify("Docset downloaded: " .. docset, vim.log.levels.INFO)
  return true, output
end

-- Remove docset
function M.remove(docset)
  utils.notify("Removing docset: " .. docset .. "...")
  local output, err = M.execute({ "remove", docset })

  if err then
    return false, err
  end

  utils.notify("Docset removed: " .. docset, vim.log.levels.INFO)
  return true, output
end

-- Search in docset
function M.search(docset, query, opts)
  opts = opts or {}
  local args = { "search", docset }

  if query and query ~= "" then
    table.insert(args, query)
  end

  if opts.ignore_case then
    table.insert(args, "-i")
  end

  if opts.whole then
    table.insert(args, "-w")
  end

  if opts.precise then
    table.insert(args, "-p")
  end

  -- Note: We don't use --porcelain for search because it removes section headers
  -- which are useful for organizing results

  local output, err = M.execute(args, { silent = true })
  if err then
    return nil, err
  end

  return utils.parse_search_results(output)
end

-- Open page
function M.open(docset, path, opts)
  opts = opts or {}
  local args = { "open", docset, path }

  if opts.ignore_fragment then
    table.insert(args, "-f")
  end

  if opts.line_numbers or config.options.line_numbers then
    table.insert(args, "-n")
  end

  -- Set column width
  local columns = opts.columns or utils.get_column_width()
  table.insert(args, "-c")
  table.insert(args, tostring(columns))

  local output, err = M.execute(args, { silent = opts.silent })
  if err then
    return nil, err
  end

  -- Strip ANSI codes for display in float window
  -- The colors look good in terminal but show as codes in buffers
  if opts.strip_ansi ~= false then
    output = utils.strip_ansi_codes(output)
  end

  return output
end

-- Check if docset exists locally
function M.docset_exists(docset)
  local args = { "list", "--exists", docset }
  local _, err = M.execute(args, { silent = true, ignore_errors = true })
  return err == nil
end

-- Get list of local docsets
function M.get_local_docsets()
  local docsets = M.list({ local_only = true, no_labels = true })
  if not docsets then
    return {}
  end

  local names = {}
  for _, ds in ipairs(docsets) do
    table.insert(names, ds.name)
  end
  return names
end

return M
