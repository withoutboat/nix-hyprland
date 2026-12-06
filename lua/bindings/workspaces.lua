local mainMod = "SUPER"
hl.bind(mainMod .. " + CTRL + H", hl.dsp.focus({ workspace = "r-1" }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.focus({ workspace = "r+1" }))
-- Close current active window / application
hl.bind(mainMod .. " + X", hl.dsp.window.close())

-- Close all windows / applications
local function close_all()
  local all_wins = hl.get_windows() or {}
  for _, w in ipairs(all_wins) do
    hl.dispatch(hl.dsp.window.close({ window = w }))
  end
end

hl.bind(mainMod .. " + Escape", close_all)
