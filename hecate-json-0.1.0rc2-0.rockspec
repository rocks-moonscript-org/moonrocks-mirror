rockspec_format = "3.0"
package = "hecate-json"
version = "0.1.0rc2-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-json.git",
  tag = "0.1.0rc2-0",
}

description = {
  summary = "Fast, correct JSON codec (RFC 8259) with integer/float fidelity, explicit null and array markers, and precise error positions.",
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
    ["hecate.json"] = "src/hecate/json/init.lua",
    ["hecate.json.errors"] = "src/hecate/json/errors.lua",
    ["hecate.json.internal.backend"] = "src/hecate/json/internal/backend.lua",
    ["hecate.json.internal.markers"] = "src/hecate/json/internal/markers.lua",
    ["hecate.json.internal.position"] = "src/hecate/json/internal/position.lua",
  },
}
