-- tk: lua
-- SPDX-License-Identifier: MIT
-- SPDX-FileCopyrightText: 2023 Birch Point SWE
package = "santoku-make"
version = "15.0.0-1"
rockspec_format = "3.0"

source = {
  url = "https://releases.santoku.dev/santoku-make/15.0.0-1/santoku-make-15.0.0-1.tar.gz",
}

description = {
  homepage = "https://santoku.dev/santoku-make",
  license = "MIT"
}

dependencies = {
  "lua == 5.1",
"lua-cjson >= 2.1.0.10",
"santoku >= 7.0.0, < 8.0.0",
"santoku-fs >= 3.0.0, < 4.0.0",
"santoku-web >= 14.0.0, < 15.0.0",
"santoku-system >= 4.0.0, < 5.0.0",
"santoku-template >= 5.0.0, < 6.0.0",
"santoku-mustache >= 3.0.0, < 4.0.0",
"santoku-bundle >= 4.0.0, < 5.0.0",
"santoku-lpeg >= 5.0.0, < 6.0.0",
"santoku-brotli >= 0.2.0, < 0.3.0",
"santoku-zlib >= 0.3.0, < 0.4.0",
"santoku-cdp >= 0.7.0, < 0.8.0"
}

build_dependencies = {
  
}

external_dependencies = {
  
}

build = {
  type = "make",
  makefile = "Makefile",
  variables = {
    LIB_EXTENSION = "$(LIB_EXTENSION)",
    TK_ROCKS_DIR = "$(PREFIX)/../..",
  },
  build_variables = {
    CC = "$(CC)",
    CXX = "$(CXX)",
    AR = "$(AR)",
    RANLIB = "$(RANLIB)",
    CFLAGS = "$(CFLAGS)",
    LIBFLAG = "$(LIBFLAG)",
    LUA_INCDIR = "$(LUA_INCDIR)",
    LUA_LIBDIR = "$(LUA_LIBDIR)",
    LUA = "$(LUA)",
    
  },
  install_variables = {
    CC = "$(CC)",
    INST_PREFIX = "$(PREFIX)",
    INST_BINDIR = "$(BINDIR)",
    INST_LIBDIR = "$(LIBDIR)",
    INST_LUADIR = "$(LUADIR)",
  }
}