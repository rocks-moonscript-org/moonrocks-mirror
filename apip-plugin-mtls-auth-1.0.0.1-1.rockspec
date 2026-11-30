local plugin_name = "mtls-auth"

package = "apip-plugin-" .. plugin_name
version = "1.0.0.1-1"
supported_platforms = { "linux", "macosx" }

source = {
  url = "git+https://github.com/veecode-gateway/apip-plugin-mtls-auth.git",
  tag = "v1.0.0.1",
}

description = {
  summary = "Kong Gateway plugin that authenticates clients by their mTLS client certificate",
  detailed = [[
    Authenticates clients by their TLS client certificate and forwards
    certificate details (PEM, fingerprint, serial, subject and issuer DN, CN, O)
    to the upstream as headers. VeeCode APIP fork of
    callistaenterprise/kong-plugin-mtls-auth, ported to the Kong 3.x plugin API.
  ]],
  homepage = "https://github.com/veecode-gateway/apip-plugin-mtls-auth",
  license = "Apache-2.0",
}

dependencies = {
}

build = {
  type = "builtin",
  modules = {
    ["kong.plugins." .. plugin_name .. ".handler"] = "kong/plugins/" .. plugin_name .. "/handler.lua",
    ["kong.plugins." .. plugin_name .. ".schema"] = "kong/plugins/" .. plugin_name .. "/schema.lua",
  },
}
