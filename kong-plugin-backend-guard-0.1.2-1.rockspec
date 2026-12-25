package = "kong-plugin-backend-guard"
version = "0.1.2-1"

source = {
  url = "git+https://github.com/xuantu55/kong-plugin-backend-guard.git",
  tag = "v0.1.2",
}

description = {
  summary = "Kong plugin that limits the number of requests in flight to a backend",
  homepage = "https://github.com/xuantu55/kong-plugin-backend-guard",
  license = "Apache-2.0",
}

-- The other modules it requires (resty.redis, resty.string, resty.random,
-- resty.signal, ngx.process) come with OpenResty.
dependencies = {
  "lua >= 5.1",
  "kong-redis-cluster == 1.8.0",
}

build = {
  type = "builtin",
  modules = {
    ["kong.plugins.backend-guard.handler"] = "kong/plugins/backend-guard/handler.lua",
    ["kong.plugins.backend-guard.lease"] = "kong/plugins/backend-guard/lease.lua",
    ["kong.plugins.backend-guard.metrics"] = "kong/plugins/backend-guard/metrics.lua",
    ["kong.plugins.backend-guard.pools"] = "kong/plugins/backend-guard/pools.lua",
    ["kong.plugins.backend-guard.proc"] = "kong/plugins/backend-guard/proc.lua",
    ["kong.plugins.backend-guard.redis"] = "kong/plugins/backend-guard/redis.lua",
    ["kong.plugins.backend-guard.response"] = "kong/plugins/backend-guard/response.lua",
    ["kong.plugins.backend-guard.schema"] = "kong/plugins/backend-guard/schema.lua",
    ["kong.plugins.backend-guard.script"] = "kong/plugins/backend-guard/script.lua",
    ["kong.plugins.backend-guard.slots"] = "kong/plugins/backend-guard/slots.lua",
    ["kong.plugins.backend-guard.sync"] = "kong/plugins/backend-guard/sync.lua",
  },
}
