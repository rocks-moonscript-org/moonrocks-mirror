rockspec_format = "3.0"
package = "hecate-migration"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-migration.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "Versioned, reversible database schema migrations with checksums and CLI integration.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-sql",
  "hecate-query",
  "hecate-log",
}

build = {
  type = "builtin",
  modules = {},
}
