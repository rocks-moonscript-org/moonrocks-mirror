local modrev = '1.1.2'
local specrev = '1'

local repo_url = 'https://ctan.org/pkg/multind'

rockspec_format = '3.0'
package = 'multind'
version = modrev .. '-' .. specrev

description = {
  summary = 'Multiple indexes in LaTeX documents',
  detailed =
  [[The package redefines \makeindex, \index and \printindex commands to deal with multiple indexes. Each command gains a first argument specifying the index in question.]],
  labels = { 'Index', 'Index multi' },
  homepage = repo_url,
  license = 'Other'
}

dependencies = { 'latex-base' }

source = {
  url = 'https://github.com/huangxg/lnotes/archive/7bbcc541d661586678d2336e0122200eb8ccf954.zip',
  dir = 'lnotes-7bbcc541d661586678d2336e0122200eb8ccf954/src',
}

build = {
  type = 'none',
  install = {
    conf = {
      ['../tex/latex/multind/multind.sty'] = 'multind.sty',
    }
  }
}
