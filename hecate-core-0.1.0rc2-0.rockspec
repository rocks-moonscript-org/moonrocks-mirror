rockspec_format = "3.0"
package = "hecate-core"
version = "0.1.0rc2-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-core.git",
  tag = "0.1.0rc2-0",
}

description = {
  summary = "Object model (classes, traits, interfaces), error hierarchy, enumerations, value objects and Lua-version compatibility shims.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.core"] = "src/hecate/core/init.lua",
    ["hecate.core.class"] = "src/hecate/core/class.lua",
    ["hecate.core.compat"] = "src/hecate/core/compat.lua",
    ["hecate.core.enumeration"] = "src/hecate/core/enumeration.lua",
    ["hecate.core.error"] = "src/hecate/core/error.lua",
    ["hecate.core.interface"] = "src/hecate/core/interface.lua",
    ["hecate.core.internal.raise"] = "src/hecate/core/internal/raise.lua",
    ["hecate.core.internal.registry"] = "src/hecate/core/internal/registry.lua",
    ["hecate.core.internal.validate"] = "src/hecate/core/internal/validate.lua",
    ["hecate.core.introspection"] = "src/hecate/core/introspection.lua",
    ["hecate.core.native"] = "src/hecate/core/native.lua",
    ["hecate.core.problem"] = "src/hecate/core/problem.lua",
    ["hecate.core.sandbox"] = "src/hecate/core/sandbox.lua",
    ["hecate.core.status"] = "src/hecate/core/status.lua",
    ["hecate.core.trait"] = "src/hecate/core/trait.lua",
    ["hecate.core.value_class"] = "src/hecate/core/value_class.lua",
    ["hecate.core.weak"] = "src/hecate/core/weak.lua",
  },
}
