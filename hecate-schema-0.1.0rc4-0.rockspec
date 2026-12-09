rockspec_format = "3.0"
package = "hecate-schema"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-schema.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "Refinement types, composition, coercion and validation with JSON Pointer error paths; emits JSON Schema 2020-12.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-json",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.schema"] = "src/hecate/schema/init.lua",
    ["hecate.schema.internal.base_types"] = "src/hecate/schema/internal/base_types.lua",
    ["hecate.schema.internal.classes"] = "src/hecate/schema/internal/classes.lua",
    ["hecate.schema.internal.emission"] = "src/hecate/schema/internal/emission.lua",
    ["hecate.schema.internal.formats"] = "src/hecate/schema/internal/formats.lua",
    ["hecate.schema.internal.json_values"] = "src/hecate/schema/internal/json_values.lua",
    ["hecate.schema.internal.model"] = "src/hecate/schema/internal/model.lua",
    ["hecate.schema.internal.tagged_union"] = "src/hecate/schema/internal/tagged_union.lua",
    ["hecate.schema.internal.validation"] = "src/hecate/schema/internal/validation.lua",
    ["hecate.schema.pattern"] = "src/hecate/schema/pattern.lua",
    ["hecate.schema.schema"] = "src/hecate/schema/schema.lua",
    ["hecate.schema.violation"] = "src/hecate/schema/violation.lua",
  },
}
