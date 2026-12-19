rockspec_format = "3.0"
package = "watchdog-tracker"
version = "0.1.0-1"
source = {
    url = "git+https://github.com/watchdogio/watchdog-lua.git",
    tag = "v0.1.0",
}
description = {
    license = "UNLICENSED",
    summary = "First-party screen views and actions for Watchdog.io",
    homepage = "https://github.com/watchdogio/watchdog-lua",
}
dependencies = { "lua >= 5.4, < 5.5", "lua-cjson >= 2.1", "lua-curl >= 0.3.13" }
build = {
    type = "builtin",
    modules = { ["watchdog.tracker"] = "watchdog.lua" },
}
