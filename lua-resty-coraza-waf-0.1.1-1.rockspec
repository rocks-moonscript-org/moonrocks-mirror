package = "lua-resty-coraza-waf"
version = "0.1.1-1"
-- the published copy also carries source.md5, added by ci/package.sh
source = {
   url = "https://github.com/api7/lua-resty-coraza-waf/releases/download/v0.1.1/lua-resty-coraza-waf-0.1.1.tar.gz",
   md5 = "5df432bd8b1fde473a1fcc5b43b4f6e2",
   dir = "lua-resty-coraza-waf-0.1.1",
}

description = {
   summary = "Coraza WAF with the OWASP CRS for OpenResty, through LuaJIT FFI",
   detailed = [[
The release ships coraza_waf.so prebuilt for Linux x86_64 and aarch64
(glibc 2.28 or later), so installing needs neither Go nor libre2.
]],
   homepage = "https://github.com/api7/lua-resty-coraza-waf",
   license = "Apache License 2.0",
}

supported_platforms = { "linux" }

dependencies = {}

build = {
   type = "make",
   build_variables = {},
   install_variables = {
      LIBDIR = "$(LIBDIR)",
      LUADIR = "$(LUADIR)",
   },
}
