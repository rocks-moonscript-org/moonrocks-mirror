rockspec_format = "3.0"
package = "stowpot"
version = "0.1.0-1"
source = {
    url = "git+https://github.com/kaskajp/stowpot.git",
    tag = "sdks/lua/v0.1.0",
    dir = "stowpot",
}
description = {
    summary = "Lua client for the Stowpot REST API",
    homepage = "https://stowpot.com/docs/sdks",
    license = "AGPL-3.0-only",
}
dependencies = {
    "lua >= 5.1, < 5.5",
    "cqueues",
    "dkjson >= 2.10",
    "http >= 0.4",
    "lpeg_patterns",
}
build = {
    type = "builtin",
    modules = { stowpot = "sdks/lua/stowpot.lua" },
    copy_directories = {},
}
