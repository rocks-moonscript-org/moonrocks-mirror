rockspec_format = "3.0"
package = "rocks-patch"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/Deepak123bharat/rocks-patch.git",
   tag = "v0.1.0",
}
description = {
   summary = "Read and apply unified text diffs in Lua",
   detailed = [[
      Parse unified diffs from a file or string, check source lines and stage
      multi-file changes before applying them. File creation and deletion are
      opt-in. Includes Teal declarations for the rocks.patch module.
   ]],
   homepage = "https://github.com/Deepak123bharat/rocks-patch",
   license = "MIT",
}
dependencies = {
   "lua >= 5.1, < 5.5",
   "rocks-fs >= 0.1.0",
   "luafilesystem",
}
build = {
   type = "builtin",
   modules = {
      ["rocks.patch"] = "src/rocks/patch.lua",
      ["rocks.patch.files"] = "src/rocks/patch/files.lua",
      ["rocks.patch.parser"] = "src/rocks/patch/parser.lua",
   },
   install = {
      lua = {
         ["rocks.patch"] = "src/rocks/patch.d.tl",
      },
   },
}
test_dependencies = {
   "busted >= 2.0",
}
test = {
   type = "busted",
   platforms = {
      windows = {
         flags = { "--exclude-tags=unix" },
      },
   },
}
