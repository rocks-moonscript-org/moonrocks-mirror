-- CONFIDENTIAL (gateway authentication control): adds the Kong origin key (hardening 1.2) to the jurnal-authz call.
local plugin_name = "authz"
local package_name = "kong-plugin-" .. plugin_name
local package_version = "1.0.4"
local rockspec_revision = "1"

local git_repo_path = "jurnal/kong-plugin-authz"
-- Repo convention: each published version has its own git ref named after it ("1.0.4"); create it before luarocks pack.
local git_checkout = package_version == "dev" and "master" or package_version


package = package_name
version = package_version .. "-" .. rockspec_revision
supported_platforms = { "linux", "macosx" }
source = {
  -- SSH, no personal account name in the published artifact (same as kong-plugin-jwt-redis-authz-1.0.0-5).
  url = "git+ssh://git@bitbucket.org/"..git_repo_path..".git",
  branch = git_checkout,
}


description = {
  summary = "This plugin is used to inject authorisation roles to header for each request to the upstream service",
  homepage = "https://bitbucket.org/"..git_repo_path,
  license = "Apache 2.0",
}

dependencies = {
  "lua-cjson >= 2.1.0.10-1"
}


build = {
  type = "builtin",
  modules = {
    ["kong.plugins."..plugin_name..".handler"] = "kong/plugins/"..plugin_name.."/handler.lua",
    ["kong.plugins."..plugin_name..".schema"] = "kong/plugins/"..plugin_name.."/schema.lua",
    ["kong.plugins."..plugin_name..".origin_key"] = "kong/plugins/"..plugin_name.."/origin_key.lua",
  }
}
