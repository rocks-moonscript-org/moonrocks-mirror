rockspec_format = "3.0"
package = "hecate-sqlite"
version = "0.1.0rc5-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-sqlite.git",
  tag = "0.1.0rc5-0",
}

description = {
  summary = "SQLite driver: C binding to the vendored amalgamation, executed on the libuv thread pool.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-sql",
}

build = {
  type = "builtin",
  modules = {},
}
