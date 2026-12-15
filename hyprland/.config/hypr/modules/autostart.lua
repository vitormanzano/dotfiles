-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--

require("modules.windowrules")

hl.on("hyprland.start", function ()
   hl.exec_cmd(terminal)
   hl.exec_cmd("nm-applet")
   hl.exec_cmd("waybar & hyprpaper & firefox & spotify-launcher")  -- hypridle sobe pelo hypridle.service (systemd --user)
   hl.exec_cmd("~/.config/hypr/scripts/media-idle-inhibit.sh")
end)
--

