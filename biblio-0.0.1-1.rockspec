local git_ref = '0.0.1'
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
      ['../bibtex/bib/biblio/epodd.bib'] = 'epodd.bib',
      ['../tex/latex/biblio/epodd.ltx'] = 'epodd.ltx',
      ['../bibtex/bib/biblio/font.bib'] = 'font.bib',
      ['../tex/latex/biblio/font.ltx'] = 'font.ltx',
      ['../bibtex/bib/biblio/gut.bib'] = 'gut.bib',
      ['../tex/latex/biblio/gut.ltx'] = 'gut.ltx',
      ['../tex/latex/biblio/gut.sty'] = 'gut.sty',
      ['../bibtex/bib/biblio/gutenberg.bib'] = 'gutenberg.bib',
      ['../tex/latex/biblio/gutenberg.ltx'] = 'gutenberg.ltx',
      ['../tex/latex/biblio/ieeestd.sty'] = 'ieeestd.sty',
      ['../tex/latex/biblio/ijqc.sty'] = 'ijqc.sty',
      ['../bibtex/bib/biblio/komoedie.bib'] = 'komoedie.bib',
      ['../tex/latex/biblio/komoedie.ltx'] = 'komoedie.ltx',
      ['../bibtex/bib/biblio/litprog.bib'] = 'litprog.bib',
      ['../tex/latex/biblio/litprog.ltx'] = 'litprog.ltx',
      ['../tex/latex/biblio/microchip.sty'] = 'microchip.sty',
      ['../bibtex/bib/biblio/printing-history.bib'] = 'printing-history.bib',
      ['../tex/latex/biblio/printing-history.ltx'] = 'printing-history.ltx',
      ['../bibtex/bib/biblio/serif.bib'] = 'serif.bib',
      ['../tex/latex/biblio/serif.ltx'] = 'serif.ltx',
      ['../bibtex/bib/biblio/sgml.bib'] = 'sgml.bib',
      ['../tex/latex/biblio/sgml.ltx'] = 'sgml.ltx',
      ['../bibtex/bib/biblio/sgml2000.bib'] = 'sgml2000.bib',
      ['../tex/latex/biblio/sgml2000.ltx'] = 'sgml2000.ltx',
      ['../bibtex/bib/biblio/sgml2010.bib'] = 'sgml2010.bib',
      ['../tex/latex/biblio/sgml2010.ltx'] = 'sgml2010.ltx',
      ['../bibtex/bib/biblio/texbook1.bib'] = 'texbook1.bib',
      ['../tex/latex/biblio/texbook1.ltx'] = 'texbook1.ltx',
      ['../bibtex/bib/biblio/texbook2.bib'] = 'texbook2.bib',
      ['../tex/latex/biblio/texbook2.ltx'] = 'texbook2.ltx',
      ['../bibtex/bib/biblio/texbook3.bib'] = 'texbook3.bib',
      ['../tex/latex/biblio/texbook3.ltx'] = 'texbook3.ltx',
      ['../bibtex/bib/biblio/texgraph.bib'] = 'texgraph.bib',
      ['../tex/latex/biblio/texgraph.ltx'] = 'texgraph.ltx',
      ['../bibtex/bib/biblio/texjourn.bib'] = 'texjourn.bib',
      ['../tex/latex/biblio/texjourn.ltx'] = 'texjourn.ltx',
      ['../tex/latex/biblio/texnames.sty'] = 'texnames.sty',
      ['../bibtex/bib/biblio/texnique.bib'] = 'texnique.bib',
      ['../tex/latex/biblio/texnique.ltx'] = 'texnique.ltx',
      ['../tex/latex/biblio/tugbib.ltx'] = 'tugbib.ltx',
      ['../tex/latex/biblio/tugbib2.ltx'] = 'tugbib2.ltx',
      ['../bibtex/bib/biblio/tugboat.bib'] = 'tugboat.bib',
      ['../tex/latex/biblio/tugboat.def'] = 'tugboat.def',
      ['../tex/latex/biblio/tugboat.ltx'] = 'tugboat.ltx',
      ['../bibtex/bib/biblio/type.bib'] = 'type.bib',
      ['../tex/latex/biblio/type.ltx'] = 'type.ltx',
      ['../bibtex/bib/biblio/typeset.bib'] = 'typeset.bib',
      ['../tex/latex/biblio/typeset.ltx'] = 'typeset.ltx',
      ['../tex/latex/biblio/widebib.sty'] = 'widebib.sty',
      ['../tex/latex/biblio/xcite.sty'] = 'xcite.sty',
    }
  }
}
