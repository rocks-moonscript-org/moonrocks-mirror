rockspec_format = "3.0"
package = "epicauth"
version = "1.1.0-1"

source = {
   url = "git+https://github.com/EpicAuth/EpicAuth-Lua-SDK.git",
   tag = "v1.1.0"
}

description = {
   summary = "Official Lua SDK for EpicAuth Authentication System (API v1.3)",
   detailed = [[
      Official Lua SDK for the EpicAuth platform (https://epicauth.cc).
      Provides single-instance session lifecycle management, licensing,
      authentication, HWID verification, pure-Lua RFC 8032 Ed25519 signature
      and anti-replay verification, secure variables, file delivery, webhooks,
      and chat capabilities across Lua 5.1-5.4, LuaJIT, Roblox, and FiveM.
   ]],
   homepage = "https://epicauth.cc",
   maintainer = "EpicAuth Team",
   license = "Elastic-2.0"
}

dependencies = {
   "lua >= 5.1"
}

build = {
   type = "builtin",
   modules = {
      ["epicauth"] = "src/epicauth/init.lua",
      ["epicauth.client"] = "src/epicauth/client.lua",
      ["epicauth.errors"] = "src/epicauth/errors.lua",
      ["epicauth.crypto"] = "src/epicauth/crypto.lua",
      ["epicauth.http"] = "src/epicauth/http.lua",
      ["epicauth.hwid"] = "src/epicauth/hwid.lua",
      ["epicauth.json"] = "src/epicauth/json.lua"
   }
}
