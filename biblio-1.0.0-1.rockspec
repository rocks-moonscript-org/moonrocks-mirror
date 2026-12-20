local git_ref = '1.0.0'
local modrev = git_ref
local specrev = '1'

local repo_url = 'https://ctan.org/pkg/biblio'

rockspec_format = '3.0'
package = 'biblio'
version = modrev .. '-' .. specrev

description = {
  summary = 'A collection of bibliographies',
  detailed =
  [[A collection of BibTeX bibliographies on TeX-related topics, including spell-checking and SGML. Each bibliography includes a LaTeX wrapper file to typeset it.]],
  labels = { 'BibTeX', 'Bibliography' },
  homepage = repo_url,
  license = 'Public Domain'
}

source = {
  url = 'https://github.com/ustctug/texrocks/releases/download/0.0.1/biblio.zip',
  dir = 'biblio'
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = 'https://mirrors.ctan.org/info/biblio.zip',
    dir = 'biblio'
  }
end

build = {
  type = 'none',
  install = {
    conf = {
      ['../tex/latex/biblio/amermathmonthly.sty'] = 'amermathmonthly.sty',
      ['../tex/latex/biblio/bibmods.sty'] = 'bibmods.sty',
      ['../tex/latex/biblio/bibnames.sty'] = 'bibnames.sty',
      ['../tex/latex/biblio/bibunits.sty'] = 'bibunits.sty',
      ['../tex/latex/biblio/canjmath.sty'] = 'canjmath.sty',
      ['../tex/latex/biblio/canmathbull.sty'] = 'canmathbull.sty',
      ['../tex/latex/biblio/gut.sty'] = 'gut.sty',
      ['../tex/latex/biblio/ieeestd.sty'] = 'ieeestd.sty',
      ['../tex/latex/biblio/ijqc.sty'] = 'ijqc.sty',
      ['../tex/latex/biblio/microchip.sty'] = 'microchip.sty',
      ['../tex/latex/biblio/texnames.sty'] = 'texnames.sty',
      ['../tex/latex/biblio/tugboat.def'] = 'tugboat.def',
      ['../tex/latex/biblio/widebib.sty'] = 'widebib.sty',
      ['../tex/latex/biblio/xcite.sty'] = 'xcite.sty',
    }
  }
}
