rockspec_format = "3.0"
package = "omnibuf"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/omnibuf/omnibuf-luau.git",
   tag = "v0.1.0",
}
description = {
   summary = "OmniBuf v1 DRAFT-1 binary wire codec for Lua 5.4, Love2D, and Defold",
   detailed = [[
Portable Lua implementation of the OmniBuf v1 DRAFT-1 wire specification with
a Luau-compatible buffer and bit32 polyfill for Lua 5.4, Love2D, and Defold.
]],
   homepage = "https://omnibuf.com/luau",
   license = "Apache-2.0",
}
dependencies = {
   "lua >= 5.1",
}
build = {
   type = "builtin",
   modules = {
      ["omnibuf"] = "lua/omnibuf.lua",
      ["omnibuf.compat_buffer"] = "lua/compat_buffer.lua",
   },
}
