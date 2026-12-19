rockspec_format = "3.0"
package = "nyzro"
version = "0.3.0-1"

source = {
   url = "https://github.com/NyboTV/Nyzro/archive/refs/tags/v0.3.0.tar.gz",
   dir = "Nyzro-0.3.0"
}

description = {
   summary = "Zero-Disk Game VFS (.nzo) and Binary Delta Patching (.nyzd) LuaJIT FFI binding for LÖVE (Love2D) and Lua engines",
   detailed = [[
Nyzro provides a pure-Rust lossless Zero-Disk Virtual File System (.nzo) and
99%+ smaller binary delta patching (.nyzd) via LuaJIT FFI.
Free for 30-day evaluation and hobby projects under 50,000 EUR annual revenue.
Commercial offline keys (NYZLIC-2): https://nyeo.eu/nyzro
   ]],
   homepage = "https://nyeo.eu/nyzro",
   license = "Proprietary (see LICENSE_SDK_COMMERCIAL.md)",
   issues_url = "https://github.com/NyboTV/Nyzro/issues",
   labels = { "gamedev", "love2d", "vfs", "compression", "delta-patch" }
}

dependencies = {
   "lua >= 5.1"
}

build = {
   type = "builtin",
   modules = {
      nyzro = "nyzro-ffi/lua/nyzro_ffi.lua"
   }
}
