local git_ref = '0.12'
local modrev = git_ref
local specrev = '1'

local repo_url = 'https://ctan.org/pkg/metalogo'

rockspec_format = '3.0'
package = 'metalogo'
version = modrev .. '-' .. specrev

description = {
  summary = 'Extended TeX logo macros',
  detailed =
  [[This package exposes spacing parameters for various TeX logos to the end user, to optimise the logos for different fonts. It was written especially for XeLaTeX users.]],
  labels = { 'Logo', 'Macro support', 'XeTeX' },
  homepage = repo_url,
  license = 'LPPL-1.3c'
}

dependencies = { 'latex-graphics', 'iftex' }

source = {
  url = 'https://github.com/ustctug/texrocks/releases/download/0.0.1/metalogo.zip',
  dir = 'metalogo'
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = 'https://mirrors.ctan.org/macros/latex/contrib/metalogo.zip',
    dir = 'metalogo'
  }
end

build_dependencies = { 'luatex', 'latex-base' }

build = {
  type = 'command',
  build_command = [[
    luatex --interaction=nonstopmode metalogo.ins
  ]],
  install = {
    conf = {
      ['../doc/latex/metalogo/metalogo.pdf'] = 'metalogo.pdf',
      ['../tex/latex/metalogo/metalogo.sty'] = 'metalogo.sty',
    }
  }
}
