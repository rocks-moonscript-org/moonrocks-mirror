local git_ref = 'zhnumber-v3.0'
-- kpathsea: Can't get directory of program name: ./xelatex
-- local git_ref = 'zhspacing-20160514'
local modrev = '2016.5.14'
local specrev = '1'

local repo_url = 'https://github.com/CTeX-org/ctex-kit'

rockspec_format = '3.0'
package = 'zhspacing'
version = modrev .. '-' .. specrev

description = {
  summary = [[Spacing for mixed CJK-English documents in XeTeX]],
  detailed =
  [[The package manages spacing in a CJK document; between consecutive Chinese letters, spaces are ignored, but a consistent space is inserted between Chinese text and English or mathematics. The package may be used by any document format under XeTeX.]],
  labels = { 'Chinese', 'XeTeX' },
  homepage = 'https://ctan.org/pkg/zhspacing',
  license = 'LPPL-1.3'
}

build_dependencies = { 'lualatex', 'latex-base', 'ctex-support' }

dependencies = { 'ulem' }

source = {
  url = repo_url .. '/archive/' .. git_ref .. '.zip',
  dir = 'ctex-kit-' .. git_ref .. '/zhspacing',
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = 'https://mirrors.ctan.org/install/macros/xetex/generic/zhspacing.tds.zip',
    dir = '.'
  }
end

build = {
  type = 'l3build',
}
