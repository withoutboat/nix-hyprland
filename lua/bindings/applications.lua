local helpers = require("lua.core.applications")
local mainMod = "SUPER"
local app, cmd_fallback, focus_or_launch = helpers.app, helpers.cmd_fallback, helpers.focus_or_launch

-- Local terminal and launcher do not need the AWG proxy.
hl.bind(mainMod .. " + Return", focus_or_launch("ghostty", "ghostty", "ghostty"))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(app("wofi --show drun")))

-- Network applications are started through the local AWG SOCKS5 proxy.
hl.bind(mainMod .. " + F", focus_or_launch("firefox", "firefox", "firefox", true))
hl.bind(mainMod .. " + S", focus_or_launch(cmd_fallback({ "slack", "Slack", "flatpak run com.slack.Slack" }), "slack", "slack", true))
hl.bind(mainMod .. " + T", focus_or_launch(cmd_fallback({ "telegram-desktop", "Telegram", "flatpak run org.telegram.desktop" }), { "telegram", "org.telegram.desktop" }, "telegram", true))
hl.bind(mainMod .. " + Z", focus_or_launch(cmd_fallback({ "zoom", "zoom-us", "flatpak run us.zoom.Zoom" }), "zoom", "zoom", true))
hl.bind(mainMod .. " + G", focus_or_launch(cmd_fallback({ "github-copilot", "github-copilot-desktop", "copilot", "flatpak run com.github.copilot" }), { "github-copilot", "github", "copilot" }, "github-copilot", true))
