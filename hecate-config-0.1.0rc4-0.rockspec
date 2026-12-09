rockspec_format = "3.0"
package = "hecate-config"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-config.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "Layered configuration (defaults, environment files, environment variables, secrets) validated by schemas at boot.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-schema",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.config"] = "src/hecate/config/init.lua",
    ["hecate.config.configuration"] = "src/hecate/config/configuration.lua",
    ["hecate.config.declaration"] = "src/hecate/config/declaration.lua",
    ["hecate.config.load"] = "src/hecate/config/load.lua",
    ["hecate.config.secret"] = "src/hecate/config/secret.lua",
    ["hecate.config.values"] = "src/hecate/config/values.lua",
  },
}
