fx_version "cerulean"
game "gta5"
lua54 "yes"

name "dps_minigames"
author "DPS Enhanced. A build of tobs_minigames by Vega."
description "Mini games for any script, in the DPS Look: lockpick, hotwire, key filing, tracker sweep, wires, keypad, thermite, fingerprint, lasers, and GTA's drill, hacking laptop and safe. A build of tobs_minigames."
-- The version of tobs_minigames this is built on.
version "1.0.0"
-- The version of the DPS work on top of it.
dps_version "0.1.0"
repository "https://github.com/DPS-Enhanced/dps_minigames"
license "GPL-3.0-or-later"

-- This resource takes the place of tobs_minigames. Do not run that next to it.
provide "tobs_minigames"

shared_scripts {
    -- Offers every function under this resource's name and under tobs_minigames. Loaded first.
    "shared/answers.lua",
    "config.lua",
    "locales/locales.lua",
    "shared/options.lua",
}

client_scripts {
    "client/gtaui.lua", -- the key bar and top-of-screen text for the drill, hack and safe
    "client/drill.lua",
    "client/hack.lua",
    "client/safe.lua",
    "client/anims.lua",
    "client/main.lua",
    "client/tracker.lua",
    "client/testmenu.lua",
}

server_scripts {
    "server/main.lua",
    "server/tracker.lua",
    "server/startup.lua",
}

ui_page "web/index.html"

files {
    "web/index.html",
    "web/style.css",
    "web/logic.js",
    "web/app.js",
    -- The fonts of the DPS Look. They ship here so nothing is loaded from the internet.
    "web/fonts/*",
}
