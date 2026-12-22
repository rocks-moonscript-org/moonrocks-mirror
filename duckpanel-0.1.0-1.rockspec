package = "duckpanel"
version = "0.1.0-1"
source = {
    url = "git+https://github.com/duckpanel/duckpanel-lua.git",
    tag = "v0.1.0",
}
description = {
    summary = "Pure Lua analytics SDK for Duckpanel",
    homepage = "https://github.com/duckpanel/duckpanel-lua",
    license = "MIT",
}
dependencies = { "lua >= 5.1, < 5.6" }
build = {
    type = "builtin",
    -- Prevent LuaRocks from collecting every root Markdown file.
    copy_directories = { "doc" },
    modules = {
        duckpanel = "duckpanel.lua",
        ["duckpanel.auto"] = "duckpanel/auto.lua",
        ["duckpanel.client"] = "duckpanel/client.lua",
        ["duckpanel.errors"] = "duckpanel/errors.lua",
        ["duckpanel.init"] = "duckpanel/init.lua",
        ["duckpanel.json"] = "duckpanel/json.lua",
        ["duckpanel.queue"] = "duckpanel/queue.lua",
        ["duckpanel.sha256"] = "duckpanel/sha256.lua",
        ["duckpanel.storage"] = "duckpanel/storage.lua",
        ["duckpanel.ttl"] = "duckpanel/ttl.lua",
        ["duckpanel.validate"] = "duckpanel/validate.lua",
        ["duckpanel.wire"] = "duckpanel/wire.lua",
    },
}
