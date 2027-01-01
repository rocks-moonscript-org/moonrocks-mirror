rockspec_format = "3.0"
package = "titan-browser"
version = "0.7.5-1"
source = {
   url = "https://github.com/mascarenhas/titan/releases/download/v0.7.5/titan-browser-0.7.5-1.tar.gz",
   md5 = "8000c2cfcddda7ff044d86c8b8fa1229",
   dir = "titan-browser-0.7.5-1"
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
   "titan == 0.7.5-1"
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
      SEED_SHA256 = "9ce2c6d1ead9ed572d2e7c077a2ef852f38dd63531d89cd659988d9d2a8001ba",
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
