rockspec_format = "3.0"
package = "luaws"
version = "0.1.0-2"
source = {
  url = "git+https://github.com/valhalla803/luaws",
   tag = "v0.1.0",
}
description = {
  summary = "Modern pure-Lua WebSocket (RFC 6455) library with pluggable transports",
  homepage = "https://github.com/valhalla803/luaws",
  license = "MIT",
labels = { "websocket", "networking", "rfc6455", "pure-lua", "async" },
}
dependencies = {
  "lua >= 5.1"
}
build = {
  type = "builtin",
  modules = {
      ["luaws"]                     = "src/luaws/init.lua",
      ["luaws.client"]              = "src/luaws/client.lua",
      ["luaws.async"]               = "src/luaws/async.lua",
      ["luaws.frame"]               = "src/luaws/frame.lua",
      ["luaws.handshake"]           = "src/luaws/handshake.lua",
      ["luaws.utils"]               = "src/luaws/utils.lua",
      ["luaws.transport.luasocket"] = "src/luaws/transport/luasocket.lua",
      ["luaws.transport.luv"]       = "src/luaws/transport/luv.lua",
   },
}
