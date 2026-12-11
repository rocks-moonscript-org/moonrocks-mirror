rockspec_format = "3.0"
package = "hecate-mongodb"
version = "0.1.0rc5-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-mongodb.git",
  tag = "0.1.0rc5-0",
}

description = {
  summary = "MongoDB driver (OP_MSG + BSON) and document mapper sharing the unit-of-work vocabulary.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-net",
}

build = {
  type = "builtin",
  modules = {},
}
