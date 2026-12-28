rockspec_format = "3.0"
package = "titan-browser"
version = "0.7.4-1"
source = {
   url = "https://github.com/mascarenhas/titan/releases/download/v0.7.4/titan-browser-0.7.4-1.tar.gz",
   md5 = "a4cedd707120ab7729dbabfb5ec35798",
   dir = "titan-browser-0.7.4-1"
}
description = {
   summary = "The Titan WebAssembly/browser target SDK",
   detailed = [[
      Builds the browser Lua runtime, standard and compiler providers,
      generated-image loader support, runner and SQLite service. Requires
      the matching native Titan, wasi-sdk 34, Binaryen 134 and Node 26.
   ]],
   homepage = "https://titan-lang.dev",
   license = "MIT"
}
supported_platforms = { "linux", "macosx", "windows" }
dependencies = {
   "lua ~> 5.5",
   "titan == 0.7.4-1"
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
      SEED_SHA256 = "ce258deae76758ac66b5ed75c44b9c1e9d797eff70fff7121f2e5fd01b563484",
      ROCKS_TREE = "$(SCRIPTS_DIR)/..",
      ROCK_LUA = "$(LUA)"
   },
   install_variables = {
      INST_PREFIX = "$(PREFIX)",
      INST_BINDIR = "$(BINDIR)",
      INST_LUADIR = "$(LUADIR)",
      INST_LIBDIR = "$(LIBDIR)"
   },
   copy_directories = { "LICENSES" }
}
