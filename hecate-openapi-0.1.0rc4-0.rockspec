rockspec_format = "3.0"
package = "hecate-openapi"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-openapi.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "OpenAPI 3.1 document assembly from the route table, schemas and project settings; served endpoint, export, lint and breaking-change diff.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-schema",
  "hecate-router",
  "hecate-json",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.openapi"] = "src/hecate/openapi/init.lua",
    ["hecate.openapi.internal.components"] = "src/hecate/openapi/internal/components.lua",
    ["hecate.openapi.internal.diff"] = "src/hecate/openapi/internal/diff.lua",
    ["hecate.openapi.internal.lint"] = "src/hecate/openapi/internal/lint.lua",
    ["hecate.openapi.internal.problem_details"] = "src/hecate/openapi/internal/problem_details.lua",
  },
}
