package = "verdictan"
version = "0.1.0-1"
source = { url = "git+https://github.com/verdictan/sdk.git", tag = "v0.1.0" }
description = {
  summary = "Verdictan gateway and API client for Lua",
  homepage = "https://github.com/verdictan/sdk", license = "MIT"
}
dependencies = { "lua >= 5.2" }
external_dependencies = { CURL = { header = "curl/curl.h" } }
build = {
  type = "builtin",
  modules = {
    verdictan = "lua/verdictan.lua",
    verdictan_http = {
      sources = {"lua/transport.c", "c/verdictan.c"},
      libraries = {"curl"}, incdirs = {"$(CURL_INCDIR)"}, libdirs = {"$(CURL_LIBDIR)"}
    }
  }
}
