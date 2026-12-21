local git_ref = '2.0'
local modrev = git_ref
local specrev = '1'

rockspec_format = '3.0'
package = 'mflogo'
version = modrev .. '-' .. specrev

description = {
  summary = 'LaTeX support for METAFONT and METAPOST logos',
  detailed =
  [[The mflogo package provides LaTeX support for the METAFONT and METAPOST logo fonts. It defines font commands to access the logo fonts directly and macros for typesetting the METAFONT and METAPOST logos.]],
  labels = { 'Logo', 'Macro support', 'Font support' },
  homepage = 'https://ctan.org/pkg/mflogo',
  license = 'LPPL-1.3c'
}

source = {
  url = 'https://mirrors.ctan.org/macros/latex/contrib/mflogo.zip',
  dir = 'mflogo'
}

build_dependencies = { 'luatex', 'latex-base' }

build = {
  type = 'command',
  build_command = [[
    luatex --interaction=nonstopmode mflogo.ins
  ]],
  install = {
    conf = {
      ['../doc/latex/mflogo/mflogo.pdf'] = 'mflogo.pdf',
      ['../tex/latex/mflogo/mflogo.sty'] = 'mflogo.sty',
      ['../tex/latex/mflogo/ulogo.fd'] = 'ulogo.fd',
      ['../fonts/tfm/public/mflogo/logo8.tfm'] = 'fonts/tfm/logo8.tfm',
      ['../fonts/tfm/public/mflogo/logo9.tfm'] = 'fonts/tfm/logo9.tfm',
      ['../fonts/tfm/public/mflogo/logo10.tfm'] = 'fonts/tfm/logo10.tfm',
      ['../fonts/tfm/public/mflogo/logobf10.tfm'] = 'fonts/tfm/logobf10.tfm',
      ['../fonts/tfm/public/mflogo/logod10.tfm'] = 'fonts/tfm/logod10.tfm',
      ['../fonts/tfm/public/mflogo/logosl8.tfm'] = 'fonts/tfm/logosl8.tfm',
      ['../fonts/tfm/public/mflogo/logosl9.tfm'] = 'fonts/tfm/logosl9.tfm',
      ['../fonts/tfm/public/mflogo/logosl10.tfm'] = 'fonts/tfm/logosl10.tfm',
      ['../fonts/map/dvips/mflogo/mflogo.map'] = 'fonts/ps-type1/hoekwater/mflogo.map',
      ['../fonts/afm/hoekwater/mflogo/logo8.afm'] = 'fonts/ps-type1/hoekwater/afm/logo8.afm',
      ['../fonts/afm/hoekwater/mflogo/logo9.afm'] = 'fonts/ps-type1/hoekwater/afm/logo9.afm',
      ['../fonts/afm/hoekwater/mflogo/logo10.afm'] = 'fonts/ps-type1/hoekwater/afm/logo10.afm',
      ['../fonts/afm/hoekwater/mflogo/logobf10.afm'] = 'fonts/ps-type1/hoekwater/afm/logobf10.afm',
      ['../fonts/afm/hoekwater/mflogo/logod10.afm'] = 'fonts/ps-type1/hoekwater/afm/logod10.afm',
      ['../fonts/afm/hoekwater/mflogo/logosl8.afm'] = 'fonts/ps-type1/hoekwater/afm/logosl8.afm',
      ['../fonts/afm/hoekwater/mflogo/logosl9.afm'] = 'fonts/ps-type1/hoekwater/afm/logosl9.afm',
      ['../fonts/afm/hoekwater/mflogo/logosl10.afm'] = 'fonts/ps-type1/hoekwater/afm/logosl10.afm',
      ['../fonts/type1/hoekwater/mflogo/logo8.pfb'] = 'fonts/ps-type1/hoekwater/logo8.pfb',
      ['../fonts/type1/hoekwater/mflogo/logo9.pfb'] = 'fonts/ps-type1/hoekwater/logo9.pfb',
      ['../fonts/type1/hoekwater/mflogo/logo10.pfb'] = 'fonts/ps-type1/hoekwater/logo10.pfb',
      ['../fonts/type1/hoekwater/mflogo/logobf10.pfb'] = 'fonts/ps-type1/hoekwater/logobf10.pfb',
      ['../fonts/type1/hoekwater/mflogo/logod10.pfb'] = 'fonts/ps-type1/hoekwater/logod10.pfb',
      ['../fonts/type1/hoekwater/mflogo/logosl8.pfb'] = 'fonts/ps-type1/hoekwater/logosl8.pfb',
      ['../fonts/type1/hoekwater/mflogo/logosl9.pfb'] = 'fonts/ps-type1/hoekwater/logosl9.pfb',
      ['../fonts/type1/hoekwater/mflogo/logosl10.pfb'] = 'fonts/ps-type1/hoekwater/logosl10.pfb',
    }
  }
}
