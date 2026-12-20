local modrev = '8.31.2'
local specrev = '1'

rockspec_format = '3.0'
package = 'natbib'
version = modrev .. '-' .. specrev

description = {
  summary = 'Flexible bibliographic citations',
  detailed =
  [[The natbib package is a LaTeX package for handling both author-year and numerical BibTeX citation styles. It also provides replacement BibTeX styles that support both citation modes, as well as the bibentry package for placing bibliography entries in the text.]],
  labels = { 'Bibliography', 'Citation' },
  homepage = 'https://ctan.org/pkg/natbib',
  license = 'LPPL-1.0'
}

source = {
  url = 'https://github.com/ustctug/texrocks/releases/download/0.0.1/natbib.zip',
  dir = 'natbib'
}

build_dependencies = { 'luatex', 'latex-base' }

dependencies = { 'latex-base' }

build = {
  type = 'command',
  build_command = [[
    luatex --interaction=nonstopmode natbib.ins
    luatex --interaction=nonstopmode bibentry.ins
  ]],
  install = {
    conf = {
      ['../doc/latex/natbib/natbib.pdf'] = 'natbib.pdf',
      ['../doc/latex/natbib/natnotes.pdf'] = 'natnotes.pdf',
      ['../doc/latex/natbib/natnotes.tex'] = 'natnotes.tex',
      ['../tex/latex/natbib/natbib.sty'] = 'natbib.sty',
      ['../tex/latex/natbib/bibentry.sty'] = 'bibentry.sty',
      ['../bibtex/bst/natbib/plainnat.bst'] = 'plainnat.bst',
      ['../bibtex/bst/natbib/abbrvnat.bst'] = 'abbrvnat.bst',
      ['../bibtex/bst/natbib/unsrtnat.bst'] = 'unsrtnat.bst',
    }
  }
}
