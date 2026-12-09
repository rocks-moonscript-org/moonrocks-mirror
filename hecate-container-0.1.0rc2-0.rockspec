rockspec_format = "3.0"
package = "hecate-container"
version = "0.1.0rc2-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-container.git",
  tag = "0.1.0rc2-0",
}

description = {
  summary = "Inversion-of-control container: bindings, lifetimes (singleton, scoped, transient), constructor injection, cycle detection at boot.",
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
    ["hecate.container"] = "src/hecate/container/init.lua",
    ["hecate.container.container"] = "src/hecate/container/container.lua",
    ["hecate.container.errors"] = "src/hecate/container/errors.lua",
    ["hecate.container.graph"] = "src/hecate/container/graph.lua",
    ["hecate.container.lifetime"] = "src/hecate/container/lifetime.lua",
  },
}
