rockspec_format = '3.0'
package = 'diver-project'
version = '0.1.0-1'
source = {
    url = 'git+https://github.com/qompassai/luarocks.git',
    dir = 'luarocks/project',
}
description = {
    summary = 'Diver project.phorge.* project catalogue, manifest, panel, wizard and handoff tooling.',
    homepage = 'https://github.com/qompassai/luarocks',
    license = 'Apache-2.0',
}
dependencies = {
    'lua >= 5.1',
    'diver-research >= 0.2.0',
    'diver-security >= 0.2.0',
}
test_dependencies = {
    'busted >= 2.0',
}
build = {
    type = 'builtin',
    modules = {
        ['project.phorge'] = 'lua/project/phorge/init.lua',
        ['project.phorge.assists'] = 'lua/project/phorge/assists.lua',
        ['project.phorge.axes'] = 'lua/project/phorge/axes.lua',
        ['project.phorge.catalogue'] = 'lua/project/phorge/catalogue.lua',
        ['project.phorge.favorites'] = 'lua/project/phorge/favorites.lua',
        ['project.phorge.generate'] = 'lua/project/phorge/generate.lua',
        ['project.phorge.handoff'] = 'lua/project/phorge/handoff.lua',
        ['project.phorge.loader'] = 'lua/project/phorge/loader.lua',
        ['project.phorge.manifest'] = 'lua/project/phorge/manifest.lua',
        ['project.phorge.metadata'] = 'lua/project/phorge/metadata.lua',
        ['project.phorge.panel'] = 'lua/project/phorge/panel.lua',
        ['project.phorge.phlow'] = 'lua/project/phorge/phlow.lua',
        ['project.phorge.render'] = 'lua/project/phorge/render.lua',
        ['project.phorge.wizard'] = 'lua/project/phorge/wizard.lua',
        ['project.phorge.writing'] = 'lua/project/phorge/writing.lua'
    }
}
test = {
    type = 'busted',
}
