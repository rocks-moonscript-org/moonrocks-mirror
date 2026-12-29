rockspec_format = "3.0"
package = "dbml-nvim-viewer"
version = "0.1.0-1"

source = {
  url = "git+https://github.com/fillipe-gsm/dbml-nvim-viewer.git",
  tag = "v0.1.0",
}

description = {
  summary = "ASCII DBML diagrams inside Neovim",
  detailed = [[
Render Database Markup Language (DBML) schemas as ASCII entity-relationship
diagrams in a Neovim scratch buffer. Provides the :DbmlView command.
]],
  homepage = "https://github.com/fillipe-gsm/dbml-nvim-viewer",
  issues_url = "https://github.com/fillipe-gsm/dbml-nvim-viewer/issues",
  license = "MIT",
  maintainer = "Fillipe Goulart",
  labels = { "neovim", "plugin", "dbml", "diagram" },
}

dependencies = {
  "lua >= 5.1",
  "dbml-ls >= 0.1.0",
}

test_dependencies = {
  "busted >= 2.0",
}

test = {
  type = "busted",
}

build = {
  type = "builtin",
  modules = {
    ["dbml-viewer"] = "lua/dbml-viewer/init.lua",
    ["dbml-viewer.layout"] = "lua/dbml-viewer/layout.lua",
    ["dbml-viewer.parse"] = "lua/dbml-viewer/parse.lua",
    ["dbml-viewer.render"] = "lua/dbml-viewer/render.lua",
    ["dbml-viewer.router"] = "lua/dbml-viewer/router.lua",
    ["dbml-viewer.view"] = "lua/dbml-viewer/view.lua",
  },
  copy_directories = {
    "plugin",
  },
}
