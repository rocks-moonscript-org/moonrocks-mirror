rockspec_format = "3.0"
package = "hecate-orm"
version = "0.1.0rc5-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-orm.git",
  tag = "0.1.0rc5-0",
}

description = {
  summary = "Object-relational mapper: data mapper with unit of work, identity map, associations and repositories.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-sql",
  "hecate-query",
  "hecate-schema",
}

build = {
  type = "builtin",
  modules = {},
}
