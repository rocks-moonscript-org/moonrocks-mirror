rockspec_format = "3.0"
package = "abliteration"
version = "0.0.1-1"
source = {
  url = "https://luarocks.org/manifests/neymark/abliteration-0.0.1.tar.gz",
  dir = "abliteration-0.0.1",
}
description = {
  summary = "Client for the abliteration.org API",
  detailed = "A catalog of abliterated and uncensored language models. Early version: lists what the API can do, no key needed. The full client follows.",
  homepage = "https://abliteration.org/api",
  license = "MIT",
  maintainer = "Catyonic OU",
  labels = { "http", "json", "api" },
}
dependencies = { "lua >= 5.1", "luasec >= 1.0", "dkjson >= 2.5" }
build = {
  type = "builtin",
  modules = { abliteration = "abliteration.lua" },
}
