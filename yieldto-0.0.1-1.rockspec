local package_name = "yieldto"
local package_version = "0.0.1"
local rockspec_revision = "1"
local github_account_name = "Tieske"
local github_repo_name = "yieldto.lua"


package = package_name
version = package_version.."-"..rockspec_revision

source = {
  url = "git+https://github.com/"..github_account_name.."/"..github_repo_name..".git",
  branch = (package_version == "scm") and "main" or nil,
  tag = (package_version ~= "scm") and package_version or nil,
}

description = {
  summary = "a yieldto implementation to handle nested coroutines",
  detailed = [[
    a yieldto implementation to handle nested coroutines
  ]],
  license = "MIT",
  homepage = "https://github.com/"..github_account_name.."/"..github_repo_name,
}

dependencies = {
  "lua >= 5.1, < 5.6",
}

build = {
  type = "builtin",

  modules = {
    ["yieldto.init"] = "src/yieldto/init.lua",
  },

  copy_directories = {
    -- can be accessed by `luarocks yieldto doc` from the commandline
    "docs",
  },
}
