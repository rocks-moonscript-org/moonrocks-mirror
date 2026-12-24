rockspec_format = "3.0"

package = "stablecoin-hot-submit"
version = "0.1.0-1"

-- The SDK lives in a monorepo: LuaRocks clones the whole repository into
-- "stablecoin.hot/", so module paths below are relative to the repo root.
-- Create the tag sdk-lua-v0.1.0 before running `luarocks upload`.
source = {
  url = "git+https://github.com/payzum-hq/stablecoin-hot-sdks.git",
  tag = "sdk-lua-v0.1.0",
}

description = {
  summary = "Submit listings to the stablecoin.hot directory using an API token",
  detailed = [[
    Lua client for POST https://stablecoin.hot/api/v1/submit.
    Create an API token at https://stablecoin.hot/developers/.
  ]],
  homepage = "https://stablecoin.hot",
  issues_url = "https://github.com/payzum-hq/stablecoin-hot-sdks/issues",
  license = "MIT",
}

dependencies = {
  "lua >= 5.1",
  "luasocket >= 3.0",
  "luasec >= 1.0",
  "lua-cjson",
}

build = {
  type = "builtin",
  modules = {
    stablecoin_hot_submit = "packages/sdk-lua/src/stablecoin_hot_submit.lua",
  },
}
