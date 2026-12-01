package = "apip-plugin-oidc"
version = "1.4.0.7-1"
supported_platforms = { "linux", "macosx" }

source = {
  url = "git+https://github.com/veecode-gateway/apip-plugin-oidc.git",
  tag = "v1.4.0.7",
}

description = {
  summary = "Kong Gateway plugins for OpenID Connect (apip-oidc) and role-based access control on top of it (apip-oidc-acl)",
  detailed = [[
    apip-oidc makes Kong an OpenID Connect relying party (authorization code
    flow with sessions) and validates bearer tokens by introspection or as
    JWTs, on top of lua-resty-openidc. apip-oidc-acl allows or denies
    requests by the roles in the claims apip-oidc authenticated. VeeCode APIP
    fork of revomatico/kong-oidc (itself a fork of nokia/kong-oidc) and
    pravin-raha/kong-plugin-oidc-acl.
  ]],
  homepage = "https://github.com/veecode-gateway/apip-plugin-oidc",
  license = "Apache-2.0",
}

dependencies = {
  -- 1.8.0 is the newest release that works with the lua-resty-openssl and
  -- lua-resty-session versions Kong 3.10 ships.
  "lua-resty-openidc == 1.8.0-1",
  -- Kong ships 0.2.3-0 (through lua-resty-gcp); any other version would add
  -- a second copy next to it.
  "lua-resty-jwt == 0.2.3-0",
}

build = {
  type = "builtin",
  modules = {
    ["kong.plugins.apip-oidc.cache"] = "kong/plugins/apip-oidc/cache.lua",
    ["kong.plugins.apip-oidc.consumer"] = "kong/plugins/apip-oidc/consumer.lua",
    ["kong.plugins.apip-oidc.filter"] = "kong/plugins/apip-oidc/filter.lua",
    ["kong.plugins.apip-oidc.handler"] = "kong/plugins/apip-oidc/handler.lua",
    ["kong.plugins.apip-oidc.schema"] = "kong/plugins/apip-oidc/schema.lua",
    ["kong.plugins.apip-oidc.session"] = "kong/plugins/apip-oidc/session.lua",
    ["kong.plugins.apip-oidc.utils"] = "kong/plugins/apip-oidc/utils.lua",
    ["kong.plugins.apip-oidc-acl.handler"] = "kong/plugins/apip-oidc-acl/handler.lua",
    ["kong.plugins.apip-oidc-acl.schema"] = "kong/plugins/apip-oidc-acl/schema.lua",
  },
}
