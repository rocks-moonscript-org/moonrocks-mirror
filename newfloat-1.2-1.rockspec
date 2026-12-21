local git_ref = 'v1.2'
local modrev = '1.2'
local specrev = '1'

local repo_url = 'https://gitlab.com/axelsommerfeldt/newfloat'

rockspec_format = '3.0'
package = 'newfloat'
version = modrev .. '-' .. specrev

description = {
  summary = 'Define new floating environments',
  detailed =
  [[The package offers the command \DeclareFloatingEnvironment, which the user may use to define new floating environments which behave like the LaTeX standard floating environments figure and table.]],
  labels = { 'Float' },
  homepage = 'https://ctan.org/pkg/newfloat',
  license = 'LPPL-1.3c'
}

dependencies = { 'latex-graphics' }

source = {
  url = repo_url .. '/-/archive/' .. git_ref .. '/' .. package .. '-' .. git_ref .. '.zip',
  dir = package .. '-' .. git_ref
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = repo_url:gsub('https', 'git+https')
  }
end

build = {
  type = 'none',
  copy_directories = { 'doc', 'tex' },
}
