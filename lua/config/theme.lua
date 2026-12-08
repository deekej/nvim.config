-- Allows Neovim to remember colorscheme that was used last during the day.
-- Additionally, automatically switches to dark theme when Dark Mode is
-- detected - either during startup or when changed...
--
-- The check for Dark mode runs every 10 seconds.

local M = {}

local theme_group = vim.api.nvim_create_augroup("GnomeAutoTheme", { clear = true })
local dark_scheme = "kanagawa-wave"
local default_day_scheme = "kanagawa-lotus"
local state_file = vim.fn.stdpath("state") .. "/colorscheme-day"

local auto_switching = false
local is_dark_env = false
local ready = false

local gsettings_cmd = { "gsettings", "get", "org.gnome.desktop.interface", "color-scheme" }

local function read_day_scheme()
  local ok, lines = pcall(vim.fn.readfile, state_file)

  if (ok and lines[1]) and (vim.trim(lines[1]) ~= "") then
    return vim.trim(lines[1])
  end

  return default_day_scheme
end

local function write_day_scheme(scheme)
  vim.fn.mkdir(vim.fn.fnamemodify(state_file, ":h"), "p")
  pcall(vim.fn.writefile, { scheme }, state_file)
end

local function apply_scheme(scheme)
  if vim.g.colors_name == scheme then
    return
  end

  auto_switching = true
  local ok = pcall(vim.cmd.colorscheme, scheme)

  if not ok and scheme ~= default_day_scheme then
    pcall(vim.cmd.colorscheme, default_day_scheme)
  end

  auto_switching = false
end

local function commit_theme(dark_style)
  is_dark_env = dark_style

  if is_dark_env then
    apply_scheme(dark_scheme)
  else
    apply_scheme(read_day_scheme())
  end

  ready = true
end

local function is_prefer_dark(res)
  return res.code == 0 and res.stdout ~= nil and res.stdout:find("prefer%-dark") ~= nil
end

function M.sync(sync)
  if sync then
    local res = vim.system(gsettings_cmd, { text = true }):wait()
    commit_theme(is_prefer_dark(res))
    return
  end

  vim.system(gsettings_cmd, { text = true }, function(res)
    local dark_style = is_prefer_dark(res)
    vim.schedule(function()
      commit_theme(dark_style)
    end)
  end)
end

function M.setup()
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = theme_group,
    callback = function(ev)
      if ready and not auto_switching and not is_dark_env and ev.match and ev.match ~= "" then
        write_day_scheme(ev.match)
      end
    end,
  })

  vim.api.nvim_create_autocmd({ "VimEnter", "FocusGained" }, {
    group = theme_group,
    callback = function()
      M.sync(false)
    end,
  })

  vim.api.nvim_create_user_command("ThemeStatus", function()
    local res = vim.system(gsettings_cmd, { text = true }):wait()

    vim.notify(table.concat({
      "color-scheme: " .. vim.trim(res.stdout or "err"),
      "is_dark_env: " .. tostring(is_dark_env),
      "saved_day: " .. read_day_scheme(),
      "active: " .. tostring(vim.g.colors_name),
    }, "\n"), vim.log.levels.INFO)
  end, { desc = "Show GNOME theme sync status" })

  local theme_timer = vim.uv.new_timer()

  if theme_timer then
    theme_timer:start(10000, 10000, function()
      M.sync(false)
    end)
  end
end

return M
