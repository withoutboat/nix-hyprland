local helpers = require("lua.core.applications")
local mainMod = "SUPER"
local app, cmd_fallback, focus_or_launch = helpers.app, helpers.cmd_fallback, helpers.focus_or_launch

-- Local terminal and launcher do not need the AWG proxy.
hl.bind(mainMod .. " + Return", focus_or_launch("ghostty", "ghostty", "ghostty"))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(app("wofi --show drun")))

-- Firefox, Slack and Telegram already use SOCKS5 through their nix-home
-- configuration/wrappers. Do not wrap them in proxychains a second time.
hl.bind(mainMod .. " + F", focus_or_launch("firefox", "firefox", "firefox"))
hl.bind(mainMod .. " + S", focus_or_launch(cmd_fallback({ "slack", "Slack", "flatpak run com.slack.Slack" }), "slack", "slack"))
hl.bind(mainMod .. " + T", focus_or_launch(cmd_fallback({ "telegram-desktop", "Telegram", "flatpak run org.telegram.desktop" }), { "telegram", "org.telegram.desktop" }, "telegram"))

-- Zoom and GitHub Copilot do not currently configure the SOCKS proxy in
-- nix-home, so launch them through the AWG proxy helper.
hl.bind(mainMod .. " + Z", focus_or_launch(cmd_fallback({ "zoom", "zoom-us", "flatpak run us.zoom.Zoom" }), "zoom", "zoom", true))
hl.bind(mainMod .. " + G", focus_or_launch(cmd_fallback({ "github-copilot", "github-copilot-desktop", "copilot", "flatpak run com.github.copilot" }), { "github-copilot", "github", "copilot" }, "github-copilot", true))
