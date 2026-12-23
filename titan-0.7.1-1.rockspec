rockspec_format = "3.0"
package = "titan"
version = "0.7.1-1"
source = {
   url = "https://github.com/mascarenhas/titan/releases/download/v0.7.1/titan-0.7.1-1.tar.gz",
   md5 = "37860598e990fe461721a0b25b3ee30c",
   dir = "titan-0.7.1-1"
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
      SEED_SHA256 = "1dd5fbe2e82e7ac9c0d4216d311ee7bc1746a4eb41b56b39cc4be5d2b9d597a5",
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
