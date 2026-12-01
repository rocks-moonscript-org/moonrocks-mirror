rockspec_format = "3.0"
package = "copytop"
version = "0.1.0-1"

source = {
   url = "git+https://bitbucket.org/copytop/copytop-lua.git",
   tag = "v0.1.0",
}

description = {
   summary = "Official Lua client for the copy.top API: what top fomo, pumpfun and Hyperliquid traders buy and sell.",
   detailed = [[
copy.top (https://copy.top) tracks what top traders buy and sell on fomo,
pumpfun and Hyperliquid, and lets people copy them. This rock is the official
Lua client for its public, read-only REST API (https://copy.top/v1): the
trader leaderboard, trader profiles, the coins top traders are buying now,
money flow, live trades, alerts and Hyperliquid markets. No key needed.
All 16 routes, typed errors, retries that honour Retry-After, an alert
iterator, HTTPS with certificate and host name checks. Nothing here places
an order. Figures are data, not advice.
]],
   homepage = "https://copy.top",
   license = "MIT",
   maintainer = "copy.top <ana@copy.top>",
   labels = { "api", "client", "crypto", "trading", "solana", "hyperliquid", "rest" },
}

dependencies = {
   "lua >= 5.1",
   "luasocket >= 3.0",
   "luasec >= 1.0",
   "dkjson >= 2.5",
}

build = {
   type = "builtin",
   modules = {
      ["copytop"] = "src/copytop.lua",
      ["copytop.errors"] = "src/copytop/errors.lua",
      ["copytop.transport"] = "src/copytop/transport.lua",
   },
   copy_directories = { "examples" },
}

test = {
   type = "command",
   script = "tests/run.lua",
}
