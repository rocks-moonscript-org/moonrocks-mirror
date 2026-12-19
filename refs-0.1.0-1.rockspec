rockspec_format = "3.0"
package = "refs"
version = "0.1.0-1"
source = {
   url = "git+https://codeberg.org/kwrjnthe/lua-refs",
   tag = "0.1.0"
}
description = {
   summary = "utilities for interacting with Lua's reference mechanism",

   detailed = "utilities for interacting with Lua's reference mechanism",

   labels = { "test", "debug", "utility" },

   homepage = "https://codeberg.org/kwrjnthe/lua-refs",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1",
}
build = {
   type = "builtin",
   modules = {
      refs = "refs.c",
   }
}
test_dependencies = {
   "luaunit >= 3.5"
}
test = {
   type = "command",
   script = "test.lua"
}
