rockspec_format = "3.0"
package = "rocks-fs"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/Deepak123bharat/rocks-fs.git",
   tag = "v0.1.0",
}
description = {
   summary = "Cross-platform file and directory operations for Lua",
   detailed = [[
      List directories, traverse trees, and copy, move or replace files
      using platform-specific filesystem operations on Unix and Windows.
   ]],
   homepage = "https://github.com/Deepak123bharat/rocks-fs",
   license = "MIT",
}
dependencies = {
   platforms = {
      unix = {
         "lua >= 5.1, < 5.5",
         "luafilesystem",
         "luasocket",
         "md5",
         "luaposix",
         "rocks-dir >= 0.1.0",
      },
      windows = {
         "lua >= 5.1, < 5.5",
         "luafilesystem >= 1.9.0",
         "luasocket",
         "md5",
         "rocks-dir >= 0.1.0",
      },
   },
}
build = {
   type = "builtin",
   platforms = {
      windows = {
         modules = {
            ["rocks.fs.win32.api"] = "src/rocks/fs/win32/api.c",
         },
      },
   },
   modules = {
      ["rocks.fs"] = "src/rocks/fs.lua",

      ["rocks.fs.unix.tools"] = "src/rocks/fs/unix/tools.lua",
      ["rocks.fs.win32.tools"] = "src/rocks/fs/win32/tools.lua",

      ["rocks.fs.freebsd"] = "src/rocks/fs/freebsd.lua",
      ["rocks.fs.linux"] = "src/rocks/fs/linux.lua",
      ["rocks.fs.macosx"] = "src/rocks/fs/macosx.lua",
      ["rocks.fs.native"] = "src/rocks/fs/native.lua",
      ["rocks.fs.netbsd"] = "src/rocks/fs/netbsd.lua",
      ["rocks.fs.tools"] = "src/rocks/fs/tools.lua",
      ["rocks.fs.unix"] = "src/rocks/fs/unix.lua",
      ["rocks.fs.win32"] = "src/rocks/fs/win32.lua",
   },
}
test_dependencies = {
   "luacov",
   "busted >= 2.0",
   "rocks-sysdetect",
}
test = {
   type = "busted",
   platforms = {
      windows = {
         flags = { "--exclude-tags=ssh,git,unix" },
      },
      unix = {
         flags = { "--exclude-tags=ssh,git" },
      },
   },
}
