rockspec_format = "3.0"
package = "hecate-query"
version = "0.1.0rc2-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-query.git",
  tag = "0.1.0rc2-0",
}

description = {
  summary = "Query builder using relational-algebra vocabulary (projection, selection, join, rename, union) and the database-schema definition API, independent of any dialect.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
}

build = {
  type = "builtin",
  modules = {},
}
