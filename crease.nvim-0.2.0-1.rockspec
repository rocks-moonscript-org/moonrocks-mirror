rockspec_format = "3.0"
package = "crease.nvim"
version = "0.2.0-1"
source = {
   url = "git+https://github.com/MarcusSanchez/crease.nvim",
   tag = "v0.2.0"
}
description = {
   summary = "Folds that read like the code they hide",
   detailed = [[
A fold plugin for Neovim. A closed fold is drawn as the line of code it
would be, in the colours it has when open; the folds are the language
server's; a caret walks the fold line; a search opens the folds over its
matches and closes them again; and what is closed is closed again the next
time.]],
   homepage = "https://github.com/MarcusSanchez/crease.nvim",
   license = "MIT",
   labels = {
      "neovim",
      "plugin"
   }
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   copy_directories = {
      "doc",
      "plugin"
   }
}
