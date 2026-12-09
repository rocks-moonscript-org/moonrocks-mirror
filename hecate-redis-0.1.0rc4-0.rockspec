rockspec_format = "3.0"
package = "hecate-redis"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-redis.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "Redis client (RESP3 with RESP2 fallback), compatible with Valkey and KeyDB.",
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
