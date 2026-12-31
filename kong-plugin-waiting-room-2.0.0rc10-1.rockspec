package = "kong-plugin-waiting-room"
version = "2.0.0rc10-1"

source = {
  url = "git+https://github.com/xuantu55/kong-plugin-waiting-room.git",
  tag = "v2.0.0-rc.10",
}

description = {
  summary = "Kong plugin that lets users wait their turn, by ticket number, before they reach an API",
  homepage = "https://github.com/xuantu55/kong-plugin-waiting-room",
  license = "Apache-2.0",
}

-- Kong has lua-resty-jwt 0.2.3 from 3.8 on. The other modules it requires (resty.redis,
-- resty.random, resty.lock, cjson) come with every Kong and OpenResty.
dependencies = {
  "lua >= 5.1",
  "lua-resty-jwt == 0.2.3",
  "kong-redis-cluster == 1.8.0",
}

build = {
  type = "builtin",
  modules = {
    ["kong.plugins.waiting-room.batch"] = "kong/plugins/waiting-room/batch.lua",
    ["kong.plugins.waiting-room.decide"] = "kong/plugins/waiting-room/decide.lua",
    ["kong.plugins.waiting-room.handler"] = "kong/plugins/waiting-room/handler.lua",
    ["kong.plugins.waiting-room.identity"] = "kong/plugins/waiting-room/identity.lua",
    ["kong.plugins.waiting-room.metrics"] = "kong/plugins/waiting-room/metrics.lua",
    ["kong.plugins.waiting-room.pass_check"] = "kong/plugins/waiting-room/pass_check.lua",
    ["kong.plugins.waiting-room.queue_endpoint"] = "kong/plugins/waiting-room/queue_endpoint.lua",
    ["kong.plugins.waiting-room.queues"] = "kong/plugins/waiting-room/queues.lua",
    ["kong.plugins.waiting-room.redis"] = "kong/plugins/waiting-room/redis.lua",
    ["kong.plugins.waiting-room.response"] = "kong/plugins/waiting-room/response.lua",
    ["kong.plugins.waiting-room.schema"] = "kong/plugins/waiting-room/schema.lua",
    ["kong.plugins.waiting-room.script"] = "kong/plugins/waiting-room/script.lua",
    ["kong.plugins.waiting-room.state"] = "kong/plugins/waiting-room/state.lua",
    ["kong.plugins.waiting-room.sync"] = "kong/plugins/waiting-room/sync.lua",
    ["kong.plugins.waiting-room.token"] = "kong/plugins/waiting-room/token.lua",
    ["kong.plugins.waiting-room.users"] = "kong/plugins/waiting-room/users.lua",
  },
}
