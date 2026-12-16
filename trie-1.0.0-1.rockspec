rockspec_format = "3.0"
package = "trie"
version = "1.0.0-1"
source = {
   url = "git+https://codeberg.org/kwrjnthe/lua-trie",
   tag = "1.0.0"
}
description = {
   summary = "compact prefix trie",
   detailed = [[data structure for prefix queries]],
   labels = { "datastructure" },

   homepage = "https://codeberg.org/kwrjnthe/lua-trie",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      trie = "trie.c"
   }
}
test_dependencies = {
   "luaunit >= 3.5"
}
test = {
   type = "command",
   script = "test.lua"
}
