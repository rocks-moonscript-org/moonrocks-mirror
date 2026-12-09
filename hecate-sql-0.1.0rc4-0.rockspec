rockspec_format = "3.0"
package = "hecate-sql"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-sql.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "Driver-agnostic SQL interfaces (drivers, connections, prepared statements, transactions and savepoints, connection pool, type mapping, instrumentation) and the translators from the query expression tree to each SQL dialect.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-net",
  "hecate-log",
  "hecate-query",
}

build = {
  type = "builtin",
  modules = {},
}
