local modrev = '3.14'
local specrev = '1'

rockspec_format = '3.0'
package = 'eplain'
version = modrev .. '-' .. specrev

description = {
  summary = 'An extended version of the plain TeX format',
  detailed =
  [[Eplain is an extended version of the plain TeX format. It provides
macros for bibliographies, indexing, tables, graphics, hyperlinks, and
other common document features while retaining the plain TeX approach.]],
  labels = { 'Format', 'Generic Macros', 'Plain TeX' },
  homepage = 'https://ctan.org/pkg/eplain',
  license = 'GPL-2.0-or-later'
}

source = {
  url = 'https://github.com/ustctug/texrocks/releases/download/0.0.1/eplain.tds.zip',
  dir = '.'
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = 'https://mirrors.ctan.org/install/macros/eplain.tds.zip',
    dir = '.'
  }
end

build = {
  type = 'builtin',
  copy_directories = { 'tex', 'doc' },
}
