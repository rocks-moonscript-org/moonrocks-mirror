rockspec_format = "3.0"
package = "panto-panels"
version = "0.1.0-1"

source = {
    url = "git+https://code.tjp.lol/panto-panels.git",
    tag = "v0.1.0",
}

description = {
    summary = "Moderated panel discussions for Pantograph agents.",
    detailed = [[
        Run a debate from std.lua with a Decider selecting speakers. Each
        panelist has its own model, role and history. Follow the discussion
        live or receive the transcript when the panel finishes. Requires a
        Pantograph host with panto.ext.background and session storage.
    ]],
    homepage = "https://code.tjp.lol/panto-panels.git/",
    license = "MIT",
    labels = { "ai", "llm", "agent", "panto", "pantograph", "extension" },
}

dependencies = { "lua >= 5.4, < 5.5", "luv >= 1.48" }

build = {
    type = "builtin",
    modules = {
        ["panto-panels"] = "init.lua",
        ["panels.seat"] = "panels/seat.lua",
        ["panels.progress"] = "panels/progress.lua",
    },
}
