rockspec_format = "3.0"
package = "panto-antigravity"
version = "0.2.0-1"

source = {
    url = "git+https://code.tjp.lol/panto-antigravity.git",
    tag = "v0.2.0",
}

description = {
    summary = "Gemini for Panto through Google's Antigravity CLI",
    homepage = "https://code.tjp.lol/panto-antigravity",
    license = "MIT",
}

supported_platforms = { "unix" }
dependencies = { "lua >= 5.4, < 5.5" }

build = {
    type = "builtin",
    modules = {
        ["panto-antigravity"] = "extensions/antigravity-acp.lua",
        ["panto-antigravity.acp"] = "acp.lua",
        ["panto-antigravity.catalog"] = "catalog.lua",
        ["panto-antigravity.quota"] = "quota.lua",
        ["panto-antigravity._usage_footer"] = "_usage_footer.lua",
    },
}
