rockspec_format = "3.0"
package = "hecate-unicode"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-unicode.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "Unicode normalisation of UTF-8 strings: NFC, NFD, Hangul syllable arithmetic and canonical reordering.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-unicode-data >= 18.0.0",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.unicode"] = "src/hecate/unicode/init.lua",
    ["hecate.unicode.errors"] = "src/hecate/unicode/errors.lua",
    ["hecate.unicode.internal.algorithm"] = "src/hecate/unicode/internal/algorithm.lua",
    ["hecate.unicode.internal.hangul"] = "src/hecate/unicode/internal/hangul.lua",
    ["hecate.unicode.internal.tables"] = "src/hecate/unicode/internal/tables.lua",
  },
}
