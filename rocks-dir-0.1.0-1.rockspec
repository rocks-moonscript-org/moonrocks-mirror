rockspec_format = "3.0"
package = "rocks-dir"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/Deepak123bharat/rocks-dir.git",
   tag = "v0.1.0",
}
description = {
   summary = "Path and URL utilities for Lua",
   detailed = [[
      Join and normalize paths, split URLs, and extract directory and file names
      without accessing the filesystem.
   ]],
   homepage = "https://github.com/Deepak123bharat/rocks-dir",
   license = "MIT",
}
dependencies = {
   "lua >= 5.1, < 5.5",
}
build = {
   type = "builtin",
   modules = {
      ["rocks.dir"] = "src/rocks/dir.lua",
   },
}
test_dependencies = {
   "busted >= 2.0",
}
test = {
   type = "busted",
}
