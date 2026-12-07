local mainMod = "SUPER"

-- Strict UWSM wrapper for application launching.
-- Network applications opt into the local AWG SOCKS5 proxy.
local function app(cmd, app_name, use_proxy)
  if use_proxy then
    cmd = "awg-proxy " .. cmd
  end

  if app_name then
    return string.format("uwsm app -a %s -- %s", app_name, cmd)
  end
  return "uwsm app -- " .. cmd
end

-- Helper to generate a shell command with binary fallbacks (e.g. telegram-desktop vs Telegram)
local function cmd_fallback(candidates)
  if type(candidates) == "string" then
    return candidates
  end
  local parts = {}
  for _, c in ipairs(candidates) do
    local bin = c:match("^%S+")
    table.insert(parts, string.format("command -v %s >/dev/null 2>&1 && exec %s", bin, c))
  end
  return string.format("sh -c '%s || exec %s'", table.concat(parts, " || "), candidates[1])
end

local function is_app(win, class_patterns)
  if not win then return false end
  local c = (win.class or ""):lower()
  local ic = (win.initial_class or ""):lower()

  if type(class_patterns) == "string" then
    class_patterns = { class_patterns }
  end

  for _, pat in ipairs(class_patterns) do
    local p = pat:lower()
    if c:find(p, 1, true) or ic:find(p, 1, true) then
      return true
    end
  end
  return false
end

local function focus_or_launch(cmd, class_patterns, app_name, use_proxy)
  return function()
    local active = hl.get_active_window()
    if active and is_app(active, class_patterns) then
      hl.exec_cmd(app(cmd, app_name, use_proxy))
      return
    end

    local all_wins = hl.get_windows() or {}
    local matching_wins = {}
    for _, w in ipairs(all_wins) do
      if is_app(w, class_patterns) and not w.hidden then
        table.insert(matching_wins, w)
      end
    end

    if #matching_wins == 0 then
      hl.exec_cmd(app(cmd, app_name, use_proxy))
      return
    end

    local active_ws = hl.get_active_workspace()
    local active_ws_id = (active_ws and type(active_ws.id) == "number") and active_ws.id or 0

    local ref_x, ref_y = 0, 0
    if active and active.at and active.size then
      ref_x = active.at.x + (active.size.x or 0) / 2
      ref_y = active.at.y + (active.size.y or 0) / 2
    else
      local cur_pos = hl.get_cursor_pos()
      if cur_pos then
        ref_x = cur_pos.x or 0
        ref_y = cur_pos.y or 0
      end
    end

    local best_win = nil
    local min_dist = math.huge

    for _, w in ipairs(matching_wins) do
      local w_ws = w.workspace
      local w_ws_id = (w_ws and type(w_ws.id) == "number") and w_ws.id or 0
      local is_same_ws = (w_ws and active_ws and w_ws == active_ws) or (w_ws_id ~= 0 and w_ws_id == active_ws_id)
      local dist

      if is_same_ws then
        local wx = (w.at and w.at.x or 0) + (w.size and w.size.x or 0) / 2
        local wy = (w.at and w.at.y or 0) + (w.size and w.size.y or 0) / 2
        local dx = wx - ref_x
        local dy = wy - ref_y
        dist = math.sqrt(dx * dx + dy * dy)
      else
        local ws_diff = math.abs(w_ws_id - active_ws_id)
        local hist = w.focus_history_id or 999
        dist = 1e6 + ws_diff * 1e4 + hist
      end

      if dist < min_dist then
        min_dist = dist
        best_win = w
      end
    end

    if best_win then
      hl.dispatch(hl.dsp.focus({ window = best_win }))
    else
      hl.exec_cmd(app(cmd, app_name, use_proxy))
    end
  end
end

return { app = app, cmd_fallback = cmd_fallback, focus_or_launch = focus_or_launch }
