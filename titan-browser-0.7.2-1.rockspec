rockspec_format = "3.0"
package = "titan-browser"
version = "0.7.2-1"
source = {
   url = "https://github.com/mascarenhas/titan/releases/download/v0.7.2/titan-browser-0.7.2-1.tar.gz",
   md5 = "46902d5a4ecaab033598d66783cf0e55",
   dir = "titan-browser-0.7.2-1"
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
   "titan == 0.7.2-1",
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
      SEED_SHA256 = "89d720e2cde06e795ee2455a0c7201913195d2e7b1c0f65d2f741246f9210f55",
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
