local git_ref = '1.10.1'
local modrev = git_ref
local specrev = '1'

local repo_url = 'https://heptapod.host/nxg/textpos'

rockspec_format = '3.0'
package = 'textpos'
version = modrev .. '-' .. specrev

dependencies = { 'everyshi' }

description = {
  summary = 'Place boxes at arbitrary positions on the LaTeX page',
  detailed =
  [[A package to facilitate the placement of boxes at absolute positions on the LaTeX page. There are several reasons why this might be useful, one important example being to help the creation of large-format conference posters.]],
  labels = { 'Layout' },
  homepage = 'https://ctan.org/pkg/textpos',
  license = 'LPPL-1.3c'
}

source = {
  url = repo_url .. '/-/archive/' .. git_ref .. '/' .. package .. '-' .. git_ref .. '.zip',
  dir = package .. '-' .. git_ref,
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = 'https://mirrors.ctan.org/macros/latex/contrib/textpos.zip',
    dir = 'textpos'
  }
end

build_dependencies = { 'luatex', 'latex-base' }

build = {
  type = 'command',
  build_command = [[
    sed -i \
      -e 's/@RELEASEDATEN@/2022\/07\/23/g' \
      -e 's/@RELEASEDATE@/2022 July 23/g' \
      -e 's/@VERSIONPLUS@/1.10.1/g' \
      -e 's/@VERSION@/1.10.1/g' \
      -e 's/@VCSINFO@/1.10.1/g' \
      -e 's/@COPYRIGHTYEARS@/1999-2020/g' \
      -e 's|@HOMEPAGE@|https://purl.org/nxg/dist/textpos|g' \
      -e 's|@HOMEREPO@|https://heptapod.host/nxg/textpos|g' \
      textpos.dtx
    luatex --interaction=nonstopmode textpos.ins
  ]],
  install = {
    conf = {
      ['../tex/latex/textpos/textpos.sty'] = 'textpos.sty',
    }
  }
}
