package = 'lua-LIVR'
version = '0.11.0-1'
source = {
    url = 'https://framagit.org/fperrad/lua-LIVR/raw/releases/lua-livr-0.11.0.tar.gz',
    md5 = '5a10a6b03bba60ddd98d8ab2f95c56a3',
    dir = 'lua-LIVR-0.11.0',
}
description = {
    summary = "Lightweight validator supporting Language Independent Validation Rules Specification (LIVR)",
    detailed = "see <https://livr-spec.org/>",
    homepage = 'https://fperrad.frama.io/lua-LIVR',
    maintainer = 'Francois Perrad',
    license = 'MIT/X11'
}
dependencies = {
    'lua >= 5.1',
    'lpeg',
--    'luautf8',  -- modifiers: to_lc & to_uc
--    'lrexlib-pcre2',  -- string: like
}
build = {
    type = 'builtin',
    modules = {
        ['LIVR']                    = 'src/LIVR.lua',
        ['LIVR.Validator']          = 'src/LIVR/Validator.lua',
        ['LIVR.helpers']            = 'src/LIVR/helpers.lua',
        ['LIVR.patterns']           = 'src/LIVR/patterns.lua',
        ['LIVR.Rules.Checksum']     = 'src/LIVR/Rules/Checksum.lua',
        ['LIVR.Rules.Common']       = 'src/LIVR/Rules/Common.lua',
        ['LIVR.Rules.Format']       = 'src/LIVR/Rules/Format.lua',
        ['LIVR.Rules.List']         = 'src/LIVR/Rules/List.lua',
        ['LIVR.Rules.Meta']         = 'src/LIVR/Rules/Meta.lua',
        ['LIVR.Rules.Modifiers']    = 'src/LIVR/Rules/Modifiers.lua',
        ['LIVR.Rules.Numeric']      = 'src/LIVR/Rules/Numeric.lua',
        ['LIVR.Rules.Special']      = 'src/LIVR/Rules/Special.lua',
        ['LIVR.Rules.String']       = 'src/LIVR/Rules/String.lua',
    },
    copy_directories = { 'docs', 'test' },
}
