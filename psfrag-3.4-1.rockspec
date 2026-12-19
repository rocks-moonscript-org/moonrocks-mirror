local git_ref = '3.04'
local modrev = git_ref:gsub('0+(%d+)', '%1')
local specrev = '1'

local repo_url = 'https://ctan.org/pkg/psfrag'

rockspec_format = '3.0'
package = 'psfrag'
version = modrev .. '-' .. specrev

description = {
  summary = 'Replacement of strings in Encapsulated PostScript figures',
  detailed =
  [[PSfrag allows LaTeX constructions to be used to replace text elements in
Encapsulated PostScript figures.]],
  labels = { 'Graphics', 'PostScript' },
  homepage = repo_url,
  license = 'Other'
}

dependencies = { 'latex-graphics' }

source = {
  url = 'https://github.com/ustctug/texrocks/releases/download/0.0.1/psfrag.zip',
  dir = 'psfrag'
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = repo_url:gsub('https', 'git+https')
  }
end

build_dependencies = { 'luatex', 'latex-base' }

build = {
  type = 'command',
  build_command = [[
luatex --interaction=nonstopmode psfrag.ins
]],
  install = {
    conf = {
      ['../tex/latex/psfrag/psfrag.sty'] = 'psfrag.sty',
      ['../dvips/psfrag/psfrag.pro'] = 'psfrag.pro',
    }
  }

}
