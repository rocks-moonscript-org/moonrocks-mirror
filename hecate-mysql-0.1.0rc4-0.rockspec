rockspec_format = "3.0"
package = "hecate-mysql"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-mysql.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "MySQL and MariaDB driver implementing the client/server protocol in Lua, reporting a descriptor of its dialect, version and capabilities.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-net",
  "hecate-sql",
}

build = {
  type = "builtin",
  modules = {},
}
