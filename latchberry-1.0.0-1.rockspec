rockspec_format = "3.0"
package = "latchberry"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/LatchBerryorg/latchberry-lua.git",
   tag = "v1.0.0",
}
description = {
   summary = "Official Lua SDK for Latchberry software licensing.",
   detailed = [[
Activate and validate license keys, cache Ed25519-signed leases for offline use and verify
offline license files. One pure-Lua file: Lua 5.1-5.4, LuaJIT and LOVE, no C modules.
HTTP through your own function, LuaSocket + LuaSec when installed, or the curl command line.
]],
   homepage = "https://latchberry.vercel.app",
   license = "MIT",
   labels = { "licensing", "license-key", "ed25519" },
}
dependencies = {
   "lua >= 5.1",
}
build = {
   type = "builtin",
   modules = {
      latchberry = "latchberry.lua",
   },
}
