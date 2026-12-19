local package_name = "homie5"
local package_version = "0.1.0"
local rockspec_revision = "1"
local github_account_name = "Tieske"
local github_repo_name = "homie5.lua"


package = package_name
version = package_version.."-"..rockspec_revision

source = {
  url = "git+https://github.com/"..github_account_name.."/"..github_repo_name..".git",
  branch = (package_version == "scm") and "main" or nil,
  tag = (package_version ~= "scm") and package_version or nil,
}

description = {
  summary = "Homie 5 implementation in Lua",
  detailed = [[
    Homie 5 implementation in Lua
  ]],
  license = "MIT",
  homepage = "https://github.com/"..github_account_name.."/"..github_repo_name,
}

dependencies = {
  "lua >= 5.2, < 5.6",
  "copas >= 4.12",
  "luamqttt >= 1.0.4",
  "statemachine >= 0.1.0",
  "mediator2 >= 2.0.0",
  "lualogging >= 1.6",
  "penlight ~> 1",
  "lua-cjson >= 2.1",
}

build = {
  type = "builtin",

  modules = {
    ["homie5.init"] = "src/homie5/init.lua",
    ["homie5.meta"] = "src/homie5/meta.lua",
    ["homie5.datatypes"] = "src/homie5/datatypes.lua",
    ["homie5.property"] = "src/homie5/property.lua",
    ["homie5.node"] = "src/homie5/node.lua",
    ["homie5.validate"] = "src/homie5/validate.lua",
    ["homie5.device"] = "src/homie5/device.lua",
    ["homie5.utils"] = "src/homie5/utils.lua",
    ["homie5.logging"] = "src/homie5/logging.lua",
  },

  copy_directories = {
    -- can be accessed by `luarocks homie5 doc` from the commandline
    "docs",
  },
}
