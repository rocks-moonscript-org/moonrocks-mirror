local git_ref = '1.2'
local modrev = git_ref
local specrev = '1'

rockspec_format = '3.0'
package = 'mflogo-font'
version = modrev .. '-' .. specrev

description = {
  summary = 'METAFONT logo fonts',
  detailed =
  [[The METAFONT logo fonts were created by Donald Knuth for his own publications. The fonts include the letters needed to typeset the METAFONT and METAPOST logos. They are provided as METAFONT source, TeX font metric files, and Adobe Type 1 fonts.]],
  labels = { 'Font', 'Font Type1', 'MF Font' },
  homepage = 'https://ctan.org/pkg/mflogo-font',
  license = 'Knuth'
}

source = {
  url = 'https://github.com/ustctug/texrocks/releases/download/0.0.1/mflogo.zip',
  dir = 'mflogo',
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = 'https://mirrors.ctan.org/fonts/mflogo.zip',
    dir = 'mflogo',
  }
end

build = {
  type = 'none',
  install = {
    conf = {
      ['../fonts/source/public/mflogo/logo.mf'] = 'mf/logo.mf',
      ['../fonts/source/public/mflogo/logo8.mf'] = 'mf/logo8.mf',
      ['../fonts/source/public/mflogo/logo9.mf'] = 'mf/logo9.mf',
      ['../fonts/source/public/mflogo/logo10.mf'] = 'mf/logo10.mf',
      ['../fonts/source/public/mflogo/logobf10.mf'] = 'mf/logobf10.mf',
      ['../fonts/source/public/mflogo/logod10.mf'] = 'mf/logod10.mf',
      ['../fonts/source/public/mflogo/logosl8.mf'] = 'mf/logosl8.mf',
      ['../fonts/source/public/mflogo/logosl9.mf'] = 'mf/logosl9.mf',
      ['../fonts/source/public/mflogo/logosl10.mf'] = 'mf/logosl10.mf',
      ['../fonts/tfm/public/mflogo/logo8.tfm'] = 'tfm/logo8.tfm',
      ['../fonts/tfm/public/mflogo/logo9.tfm'] = 'tfm/logo9.tfm',
      ['../fonts/tfm/public/mflogo/logo10.tfm'] = 'tfm/logo10.tfm',
      ['../fonts/tfm/public/mflogo/logobf10.tfm'] = 'tfm/logobf10.tfm',
      ['../fonts/tfm/public/mflogo/logod10.tfm'] = 'tfm/logod10.tfm',
      ['../fonts/tfm/public/mflogo/logosl8.tfm'] = 'tfm/logosl8.tfm',
      ['../fonts/tfm/public/mflogo/logosl9.tfm'] = 'tfm/logosl9.tfm',
      ['../fonts/tfm/public/mflogo/logosl10.tfm'] = 'tfm/logosl10.tfm',
      ['../fonts/map/dvips/mflogo-font/mflogo.map'] = 'ps-type1/hoekwater/mflogo.map',
      ['../fonts/afm/hoekwater/mflogo-font/logo8.afm'] = 'ps-type1/hoekwater/afm/logo8.afm',
      ['../fonts/afm/hoekwater/mflogo-font/logo9.afm'] = 'ps-type1/hoekwater/afm/logo9.afm',
      ['../fonts/afm/hoekwater/mflogo-font/logo10.afm'] = 'ps-type1/hoekwater/afm/logo10.afm',
      ['../fonts/afm/hoekwater/mflogo-font/logobf10.afm'] = 'ps-type1/hoekwater/afm/logobf10.afm',
      ['../fonts/afm/hoekwater/mflogo-font/logod10.afm'] = 'ps-type1/hoekwater/afm/logod10.afm',
      ['../fonts/afm/hoekwater/mflogo-font/logosl8.afm'] = 'ps-type1/hoekwater/afm/logosl8.afm',
      ['../fonts/afm/hoekwater/mflogo-font/logosl9.afm'] = 'ps-type1/hoekwater/afm/logosl9.afm',
      ['../fonts/afm/hoekwater/mflogo-font/logosl10.afm'] = 'ps-type1/hoekwater/afm/logosl10.afm',
      ['../fonts/type1/hoekwater/mflogo-font/logo8.pfb'] = 'ps-type1/hoekwater/logo8.pfb',
      ['../fonts/type1/hoekwater/mflogo-font/logo9.pfb'] = 'ps-type1/hoekwater/logo9.pfb',
      ['../fonts/type1/hoekwater/mflogo-font/logo10.pfb'] = 'ps-type1/hoekwater/logo10.pfb',
      ['../fonts/type1/hoekwater/mflogo-font/logobf10.pfb'] = 'ps-type1/hoekwater/logobf10.pfb',
      ['../fonts/type1/hoekwater/mflogo-font/logod10.pfb'] = 'ps-type1/hoekwater/logod10.pfb',
      ['../fonts/type1/hoekwater/mflogo-font/logosl8.pfb'] = 'ps-type1/hoekwater/logosl8.pfb',
      ['../fonts/type1/hoekwater/mflogo-font/logosl9.pfb'] = 'ps-type1/hoekwater/logosl9.pfb',
      ['../fonts/type1/hoekwater/mflogo-font/logosl10.pfb'] = 'ps-type1/hoekwater/logosl10.pfb',
    }
  }
}