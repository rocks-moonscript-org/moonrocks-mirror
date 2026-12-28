local package_name = "busted-luamqttt"
local package_version = "0.6.0"
local rockspec_revision = "1"
local github_account_name = "Tieske"
local github_repo_name = "busted-luamqttt"


package = package_name
version = package_version.."-"..rockspec_revision

source = {
  url = "git+https://github.com/"..github_account_name.."/"..github_repo_name..".git",
  branch = (package_version == "scm") and "main" or nil,
  tag = (package_version ~= "scm") and package_version or nil,
}

description = {
  summary = "test tools for developing LuaMQTTT driven Lua applications",
  detailed = [[
    test tools for developing LuaMQTTT driven Lua applications
  ]],
  license = "MIT",
  homepage = "https://github.com/"..github_account_name.."/"..github_repo_name,
}

dependencies = {
  "lua >= 5.2, < 5.6",
  -- NOTE: git has tags up to v3.4.1, but the published rock lags far behind
  -- (last published: t1.0.4) -- see the Homie 5 ecosystem plan's "LuaRocks
  -- publishing deferred" decision. mqtt/ is unchanged between t1.0.4 and
  -- the current source other than a comment typo fix, so this floor is both
  -- the real ceiling LuaRocks can satisfy today and still API-safe.
  "luamqttt >= 1.0.4",
  "copas >= 4.12.0",
  "busted-copas >= 0.1.0",
  -- used by real_broker for shelling out (pl.utils.executeex) and creating
  -- its config directory (pl.dir.makepath); 1.1.1 is when executeex was
  -- added (makepath is older still)
  "penlight >= 1.1.1",
}

build = {
  type = "builtin",

  modules = {
    ["busted-luamqttt.init"] = "src/busted-luamqttt/init.lua",
    ["busted-luamqttt.fake_broker4"] = "src/busted-luamqttt/fake_broker4.lua",
    ["busted-luamqttt.fake_broker5"] = "src/busted-luamqttt/fake_broker5.lua",
    ["busted-luamqttt.real_broker"] = "src/busted-luamqttt/real_broker.lua",
    ["busted-luamqttt.recorder"] = "src/busted-luamqttt/recorder.lua",
    ["busted-luamqttt.connect"] = "src/busted-luamqttt/connect.lua",
    ["busted-luamqttt.force_reconnect"] = "src/busted-luamqttt/force_reconnect.lua",
  },

  copy_directories = {
    -- can be accessed by `luarocks busted-luamqttt doc` from the commandline
    "docs",
  },
}
