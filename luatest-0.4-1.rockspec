rockspec_format = "3.0"
package = "luatest"
version = "0.4-1"
source = {
   url = "git+https://github.com/mblayman/luatest",
   tag = "v0.4"
}
description = {
   summary = "A Lua test runner",
   detailed = "A Lua test runner",
   homepage = "https://github.com/mblayman/luatest",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1, < 5.6",
   "ansicolors",
   "argparse >= 0.7.2",
   "inspect",
   "lua-toml",
   "luassert",
   "luacov >= 0.17.0",
   "luacov-reporter-lcov",
   "penlight >= 1.15.0"
}
build = {
   type = "builtin",
   install = {
      bin = {
         "bin/luatest"
      }
   }
}
