-- TODO: get name and version
local package_name = "bennu"
local package_version = "1.0.0"
local rockspec_revision = "0"
--
local rockspec_version = ("%s-%s"):format(package_version, rockspec_revision)
local archive_version = ("v%s"):format(package_version)
local project_version = ("%s-%s"):format(package_name, archive_version)
-- Repository
local dev_repo_site = "https://codeberg.org"
local dev_user_name = "nimiux"
local dev_repo_name = package_name

package = package_name
version = rockspec_version
source = {
   url = ("%s/%s/%s/releases/download/%s/%s.tar.gz"):format(
      dev_repo_site,
      dev_user_name,
      dev_repo_name,
      archive_version,
      project_version
   ),
   dir = project_version,
}
description = {
   summary = "Lua functions",
   detailed = [[
    Small framework for everyday work at a GNU/Linux system
  ]],
   homepage = "http://freeshell.de/nimiux",
   license = "Unlicense <http://unlicense.org>",
}
dependencies = {
   "ansicolors >= 1.0.2",
   "argparse 0.7.2-1",
   "fun >=0.1.3",
   "inspect >= 3.1.3",
   "lua >= 5.5",
   "lua-hash >= 0.1.1",
   "luaposix >= 38",
   "penlight >= 1.15.0",
   "say >= 1.4.1-3",
}
build = {
   type = "builtin",
   modules = {
      ["bennu.base"] = "src/base.lua",
      ["bennu.functional"] = "src/functional.lua",
      ["bennu.init"] = "src/init.lua",
      ["bennu.log"] = "src/log.lua",
      ["bennu.misc"] = "src/misc.lua",
      ["bennu.notify"] = "src/notify.lua",
      ["bennu.repos"] = "src/repos.lua",
      ["bennu.storage"] = "src/storage.lua",
      ["bennu.sys"] = "src/sys.lua",
      ["bennu.languages.en"] = "src/languages/en.lua",
      ["bennu.languages.es"] = "src/languages/es.lua",
   },
}
