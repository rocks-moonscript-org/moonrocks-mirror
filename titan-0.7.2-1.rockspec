rockspec_format = "3.0"
package = "titan"
version = "0.7.2-1"
source = {
   url = "https://github.com/mascarenhas/titan/releases/download/v0.7.2/titan-0.7.2-1.tar.gz",
   md5 = "a4e8b64cac45c2c91d470c6c5a4b0642",
   dir = "titan-0.7.2-1"
}
description = {
   summary = "The native Titan compiler, runtime and standard library",
   detailed = [[
      Builds the native compiler and providers from source using the verified
      portable compiler in this release on Linux x64, macOS arm64, and Windows
      x64 (CLANG64). Requires Node 26 with JSPI, LLVM and Clang 23.1, CMake,
      and OpenSSL 3 or newer.
   ]],
   homepage = "https://titan-lang.dev",
   license = "MIT"
}
supported_platforms = { "linux", "macosx", "windows" }
dependencies = {
   "lua ~> 5.5",
   "luafilesystem >= 1.9.0",
   "luv >= 1.52.1"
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
   build_target = "all",
   install_target = "install",
   variables = {
      PREFIX = "$(LUA_DIR)",
      SEED_SHA256 = "89d720e2cde06e795ee2455a0c7201913195d2e7b1c0f65d2f741246f9210f55",
      ROCKS_TREE = "$(SCRIPTS_DIR)/..",
      ROCK_LUA = "$(LUA)"
   },
   install_variables = {
      INST_PREFIX = "$(PREFIX)",
      INST_BINDIR = "$(BINDIR)",
      INST_LIBDIR = "$(LIBDIR)"
   },
   copy_directories = { "LICENSES" }
}
