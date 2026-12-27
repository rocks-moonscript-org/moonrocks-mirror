local git_ref = 'v3.29'
local modrev = git_ref:gsub('v', '')
local specrev = '3'

local repo_url = 'https://github.com/latex3/luaotfload'

rockspec_format = '3.0'
package = 'luaotfload'
version = modrev .. '-' .. specrev

build_dependencies = { 'luatex', 'latex-base' }

dependencies = { 'lualibs', 'lua-uni-algos', 'alt-getopt' }

description = {
  summary = 'OpenType ‘loader’ for Plain TeX and LaTeX',
  detailed =
  [[The package adopts the TrueType/OpenType Font loader code provided in ConTeXt, and adapts it to use in Plain TeX and LaTeX. It works under LuaLaTeX only.]],
  labels = { 'Font use', 'LuaTeX' },
  homepage = repo_url,
  license = 'GPL-2.0'
}

source = {
  url = repo_url .. '/archive/' .. git_ref .. '.zip',
  dir = package .. '-' .. modrev,
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = repo_url:gsub('https', 'git+https')
  }
end

build = {
  type = 'l3build',
  patches = {
    ["fix-find_file.diff"] = [[
--- old/src/luaotfload-init.lua
+++ new/src/luaotfload-init.lua
@@ -16,7 +16,7 @@ assert(luaotfload_module, "This is a part of luaotfload and should not be loaded


 local setmetatable = setmetatable
-local kpsefind_file   = kpse.find_file
+local kpsefind_file   = kpse.lookup
 local lfsisdir     = lfs.isdir

 --[[doc--
]],
    ["fix-kpse.diff"] = [=[
--- old/src/luaotfload-tool.lua
+++ new/src/luaotfload-tool.lua
@@ -43,7 +43,7 @@ see the luaotfload documentation for more info. Report bugs to

 --doc]]--

-kpse.set_program_name "luatex"
+kpse.set_program_name "luahbtex"

 local iowrite         = io.write
 local kpsefind_file   = kpse.find_file
]=],
},
  variables = {
    GITHUB_REF_TYPE = 'tag',
    GITHUB_REF_NAME = git_ref,
  }
}

deploy = {
  wrap_bin_scripts = false
}
