-- tk: lua
-- SPDX-License-Identifier: MIT
-- SPDX-FileCopyrightText: 2023 Birch Point SWE
package = "santoku-cdp"
version = "0.9.0-1"
rockspec_format = "3.0"

source = {
  url = "https://releases.santoku.dev/santoku-cdp/0.9.0-1/santoku-cdp-0.9.0-1.tar.gz",
}

description = {
  homepage = "https://santoku.dev/santoku-cdp",
  license = "MIT"
}

dependencies = {
  "lua == 5.1",
"santoku >= 7.1.0, < 8.0.0",
"santoku-fs >= 3.0.0, < 4.0.0",
"santoku-lpeg >= 5.2.1, < 6.0.0",
"santoku-net >= 0.2.2, < 0.3.0",
"santoku-system >= 4.0.0, < 5.0.0",
"lua-cjson >= 2.1.0.10",
"argparse >= 0.7.2-1, < 1.0.0"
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