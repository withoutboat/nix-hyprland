local mainMod = "SUPER"
local smart_navigate = require("lua.features.smart_navigation")

hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + H", smart_navigate("left"))
hl.bind(mainMod .. " + L", smart_navigate("right"))
