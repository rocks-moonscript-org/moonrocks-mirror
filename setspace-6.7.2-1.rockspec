local git_ref = '409117f2b0a2ac351e014e1d7b29962b275c6284'
local modrev = '6.7.2'
local specrev = '1'

local repo_url = 'https://github.com/latex-package-repositories/setspace'

rockspec_format = '3.0'
package = 'setspace'
version = modrev .. '-' .. specrev

description = {
  summary = 'Set space between lines',
  detailed =
  [[Provides support for setting the spacing between lines in a document. Package options include singlespacing, onehalfspacing, and doublespacing. Alternatively the spacing can be changed as required with the \singlespacing, \onehalfspacing, and \doublespacing commands. Other size spacings also available.]],
  labels = { 'Line spacing', 'Layout' },
  homepage = 'https://ctan.org/pkg/setspace',
  license = 'LPPL-1.3c'
}

source = {
  url = repo_url .. '/archive/' .. git_ref .. '.zip',
  dir = package .. '-' .. git_ref,
}

build = {
  type = 'none',
  install = {
    conf = {
      -- ['../doc/latex/setspace/setspace-doc.pdf'] = 'setspace-doc.pdf',
      ['../tex/latex/setspace/setspace.sty'] = 'setspace.sty',
    }
  }
}
