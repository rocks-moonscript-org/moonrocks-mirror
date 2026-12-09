rockspec_format = "3.0"
package = "hecate-unicode-data"
version = "18.0.0-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-unicode-data.git",
  tag = "v18.0.0",
}

description = {
  summary = "Generated Unicode Character Database tables (combining classes, canonical decompositions and compositions), versioned by the Unicode version.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "Unicode-3.0",
}

dependencies = {
  "lua >= 5.5, < 5.6",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.unicode_data"] = "src/hecate/unicode_data/init.lua",
    ["hecate.unicode_data.combining_class"] = "src/hecate/unicode_data/combining_class.lua",
    ["hecate.unicode_data.composition"] = "src/hecate/unicode_data/composition.lua",
    ["hecate.unicode_data.decomposition"] = "src/hecate/unicode_data/decomposition.lua",
  },
}
