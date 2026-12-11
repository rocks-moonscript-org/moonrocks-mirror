rockspec_format = "3.0"
package = "hecate-router"
version = "0.1.0rc5-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-router.git",
  tag = "0.1.0rc5-0",
}

description = {
  summary = "Radix-tree router over URI templates (RFC 6570 level-1 subset) with 404/405 handling and reverse routing.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.router"] = "src/hecate/router/init.lua",
    ["hecate.router.errors"] = "src/hecate/router/errors.lua",
    ["hecate.router.path"] = "src/hecate/router/path.lua",
    ["hecate.router.router"] = "src/hecate/router/router.lua",
    ["hecate.router.template"] = "src/hecate/router/template.lua",
    ["hecate.router.tree"] = "src/hecate/router/tree.lua",
  },
}
