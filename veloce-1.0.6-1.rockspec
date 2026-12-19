package = "veloce"
version = "1.0.6-1"

source = {
    url = "git+https://github.com/Victor-Augusto-Aluno-Cps/veloce.git",
    tag = "v1.0.6"
}

description = {
    summary = "A fast and lightweight Lua framework for building HTTP servers",
    detailed = [[
Veloce is a lightweight HTTP server framework for Lua 5.1 and newer.
It supports routing, middleware, JSON, bounded request queues and a
configurable pool of Lua Lanes workers.
]],
    homepage = "https://github.com/Victor-Augusto-Aluno-Cps/veloce",
    license = "MIT"
}

dependencies = {
    "lua >= 5.1",
    "luasocket >= 3.0",
    "lanes >= 3.16"
}

build = {
    type = "builtin",
    modules = {
        ["veloce"] = "veloce/init.lua",
        ["veloce.veloce"] = "veloce/veloce.lua",
        ["veloce.core.aplication"] = "veloce/core/aplication.lua",
        ["veloce.core.functions"] = "veloce/core/functions.lua",
        ["veloce.core.server"] = "veloce/core/server.lua",
        ["veloce.utils.json"] = "veloce/utils/json.lua",
        ["veloce.utils.path"] = "veloce/utils/path.lua",
        ["veloce.utils.status"] = "veloce/utils/status.lua"
    }
}
