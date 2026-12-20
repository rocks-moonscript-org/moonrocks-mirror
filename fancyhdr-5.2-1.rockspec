local git_ref = '5.2'
local modrev = git_ref
local specrev = '1'

local repo_url = 'https://github.com/pietvo/fancyhdr'

rockspec_format = '3.0'
package = 'fancyhdr'
version = modrev .. '-' .. specrev

description = {
  summary = [[Extensive control of page headers and footers in LaTeX]],
  detailed =
  [[The package provides extensive facilities for constructing headers and footers, and for controlling their use, including at times when LaTeX would automatically change the heading style in use. The distribution also includes extramarks for additional marks and compatibility packages for older versions of fancyhdr.]],
  labels = { 'Header', 'Footer' },
  homepage = repo_url,
  license = 'LPPL-1.3'
}

source = {
  url = repo_url .. '/releases/download/' .. git_ref .. '/fancyhdr-dist-' .. git_ref .. '.zip',
  dir = package,
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = 'https://mirrors.ctan.org/macros/latex/contrib/fancyhdr.zip',
    dir = package,
  }
end

build = {
  type = 'builtin',
  install = {
    conf = {
      ['../tex/latex/fancyhdr/fancyhdr.sty'] = 'fancyhdr.sty',
      ['../tex/latex/fancyhdr/fancyheadings.sty'] = 'fancyheadings.sty',
      ['../tex/latex/fancyhdr/extramarks.sty'] = 'extramarks.sty',
      ['../tex/latex/fancyhdr/extramarks-v4.sty'] = 'extramarks-v4.sty',
      ['../doc/latex/fancyhdr/fancyhdr.pdf'] = 'fancyhdr.pdf',
    }
  }
}
