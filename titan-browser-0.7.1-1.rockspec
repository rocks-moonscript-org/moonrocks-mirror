rockspec_format = "3.0"
package = "titan-browser"
version = "0.7.1-1"
source = {
   url = "https://github.com/mascarenhas/titan/releases/download/v0.7.1/titan-browser-0.7.1-1.tar.gz",
   md5 = "bcb4da34bb7f5d9b65c4d75eb1cb5552",
   dir = "titan-browser-0.7.1-1"
}
description = {
   summary = "The Titan WebAssembly/browser target SDK",
   detailed = [[
      Builds the browser Lua runtime, standard and compiler providers,
      generated-image loader support, runner and SQLite service. Requires
      the matching native Titan, wasi-sdk 34, Binaryen 133 and Node 26.
   ]],
   homepage = "https://titan-lang.dev",
   license = "MIT"
}
supported_platforms = { "linux", "macosx", "windows" }
dependencies = {
   "lua ~> 5.5",
   "titan == 0.7.1-1",
   "lpeglabel >= 1.6.2",
   "argparse >= 0.7.0"
}
hooks = {
   post_install = '"$(LUA)" "$(PREFIX)/installer/titan_install.lua" publish "$(PREFIX)" "$(SCRIPTS_DIR)/.." "$(LUA_DIR)" "$(LUA_BINDIR)/luarocks"',
   platforms = {
      windows = {
         post_install = '"$(LUA)" "$(PREFIX)/installer/titan_install.lua" publish "$(PREFIX)" "$(SCRIPTS_DIR)/.." "$(LUA_DIR)" "$(LUA_BINDIR)/luarocks.exe"'
      }
   }
}
build = {
   type = "make",
   build_target = "browser-sdk",
   install_target = "install-browser-sdk",
   variables = {
      PREFIX = "$(LUA_DIR)",
      SEED_SHA256 = "1dd5fbe2e82e7ac9c0d4216d311ee7bc1746a4eb41b56b39cc4be5d2b9d597a5",
      ROCKS_TREE = "$(SCRIPTS_DIR)/..",
      ROCK_LUA = "$(LUA)"
   },
   install_variables = {
      INST_PREFIX = "$(PREFIX)",
      INST_BINDIR = "$(BINDIR)",
      INST_LUADIR = "$(LUADIR)"
   },
   copy_directories = { "LICENSES" }
}
