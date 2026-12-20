local git_ref = '1.0c'
local _git_ref = git_ref:gsub('[^0-9.]', '')
local modrev = _git_ref .. '.' .. git_ref:gsub('[0-9.]', ''):byte() - 0x60
local specrev = '1'

local repo_url = 'https://ctan.org/pkg/warpcol'

rockspec_format = '3.0'
package = 'warpcol'
version = modrev .. '-' .. specrev

description = {
  summary = 'Numerical column definition',
  detailed =
  [[The warpcol package defines a tabular column type for formatting numerical columns in LaTeX. The column type enables numerical items to be right justified relative to each other, while centred beneath the column label.]],
  labels = { 'Table', 'Numbers' },
  homepage = repo_url,
  license = 'LPPL-1.0'
}

dependencies = { 'latex-tools' }

source = {
  url = 'https://github.com/ustctug/texrocks/releases/download/0.0.1/warpcol.zip',
  dir = 'warpcol'
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = 'https://mirrors.ctan.org/macros/latex/contrib/warpcol.zip',
    dir = 'warpcol'
  }
end

build_dependencies = { 'luatex', 'latex-base' }

build = {
  type = 'command',
  build_command = [[
    luatex --interaction=nonstopmode warpcol.ins
  ]],
  install = {
    conf = {
      ['../doc/latex/warpcol/warpcol.pdf'] = 'warpcol.pdf',
      ['../tex/latex/warpcol/warpcol.sty'] = 'warpcol.sty',
    }
  }
}
