local helpers = require("lua.core.applications")
local app = helpers.app
local mainMod = "SUPER"
-- ==========================================
-- SCREENSHOTS (Interactive UI zone selection & Swappy editor)
-- ==========================================
local screenshot_cmd = [[sh -c 'GEOM=$(slurp -d -b 1e1e2ecc -c cba6f7ff -s cba6f733) && [ -n "$GEOM" ] && grim -g "$GEOM" - | swappy -f -']]
local screenshot_copy_cmd = [[sh -c 'GEOM=$(slurp -d -b 1e1e2ecc -c cba6f7ff -s cba6f733) && [ -n "$GEOM" ] && grim -g "$GEOM" - | wl-copy -t image/png']]

hl.bind("Print", hl.dsp.exec_cmd(app(screenshot_cmd, "swappy")))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(app(screenshot_cmd, "swappy")))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(app(screenshot_copy_cmd, "grim")))
