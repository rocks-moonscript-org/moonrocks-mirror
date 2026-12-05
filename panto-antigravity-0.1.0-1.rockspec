rockspec_format = "3.0"
package = "panto-antigravity"
version = "0.1.0-1"

source = {
    url = "git+https://code.tjp.lol/public/panto-antigravity.git",
    tag = "v0.1.0",
}

description = {
    summary = "Interactive Gemini chat through Google's Antigravity CLI in Panto",
    homepage = "https://code.tjp.lol/public/panto-antigravity",
    license = "MIT",
}

supported_platforms = { "macosx" }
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
