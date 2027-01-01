rockspec_format = "3.0"
package = "titan"
version = "0.7.5-1"
source = {
   url = "https://github.com/mascarenhas/titan/releases/download/v0.7.5/titan-0.7.5-1.tar.gz",
   md5 = "6f16cf326ca8d0864664e88de42b2f50",
   dir = "titan-0.7.5-1"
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
   "lua ~> 5.5"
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
      SEED_SHA256 = "9ce2c6d1ead9ed572d2e7c077a2ef852f38dd63531d89cd659988d9d2a8001ba",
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
