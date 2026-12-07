local helpers = require("lua.core.applications")
local mainMod = "SUPER"
local app, focus_or_launch = helpers.app, helpers.focus_or_launch

-- Local applications are launched directly.
hl.bind(mainMod .. " + Return", focus_or_launch("ghostty", "ghostty", "ghostty"))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(app("wofi --show drun")))

-- Network applications are launched only through explicit wrappers supplied
-- by nix-home. Hyprland does not implement proxying or fall back to unproxied
-- application binaries.
hl.bind(mainMod .. " + F", focus_or_launch("firefox-proxy", "firefox", "firefox"))
hl.bind(mainMod .. " + S", focus_or_launch("slack-proxy", "slack", "slack"))
hl.bind(mainMod .. " + T", focus_or_launch("telegram-proxy", { "telegram", "org.telegram.desktop" }, "telegram"))
hl.bind(mainMod .. " + Z", focus_or_launch("zoom-proxy", "zoom", "zoom"))
hl.bind(mainMod .. " + G", focus_or_launch("github-copilot-proxy", { "github-copilot", "github", "copilot" }, "github-copilot"))
