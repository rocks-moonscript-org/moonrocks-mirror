-- tk: lua
-- SPDX-License-Identifier: MIT
-- SPDX-FileCopyrightText: 2023 Birch Point SWE
package = "santoku-make"
version = "14.1.0-1"
rockspec_format = "3.0"

source = {
  url = "https://releases.santoku.dev/santoku-make/14.1.0-1/santoku-make-14.1.0-1.tar.gz",
}

description = {
  homepage = "https://santoku.dev/santoku-make",
  license = "MIT"
}

dependencies = {
  "lua == 5.1",
"lua-cjson >= 2.1.0.10",
"santoku >= 6.3.0, < 7.0.0",
"santoku-fs >= 2.7.1, < 3.0.0",
"santoku-web >= 13.2.1, < 14.0.0",
"santoku-system >= 3.2.1, < 4.0.0",
"santoku-template >= 4.0.0, < 5.0.0",
"santoku-mustache >= 2.3.3, < 3.0.0",
"santoku-bundle >= 3.4.1, < 4.0.0",
"santoku-lpeg >= 4.0.1, < 5.0.0",
"santoku-brotli >= 0.1.6, < 0.2.0",
"santoku-zlib >= 0.2.4, < 0.3.0",
"santoku-cdp >= 0.6.0, < 0.7.0"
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