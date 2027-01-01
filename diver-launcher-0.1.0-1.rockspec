rockspec_format = '3.0'
package = 'diver-launcher'
version = '0.1.0-1'
source = {
    url = 'git+https://github.com/qompassai/luarocks.git',
    dir = 'luarocks/launcher',
}
description = {
    summary = 'Diver launcher.* live-filtering application launcher: JSON registry, fuzzy menu, platform-aware argv launch.',
    homepage = 'https://github.com/qompassai/luarocks',
    license = 'Apache-2.0',
}
dependencies = {
    'lua >= 5.1',
    'diver-config >= 0.2.0',
    'diver-utils >= 0.2.0',
}
test_dependencies = {
    'busted >= 2.0',
}
build = {
    type = 'builtin',
    modules = {
        ['launcher'] = 'lua/launcher/init.lua',
        ['launcher.menu'] = 'lua/launcher/menu.lua',
        ['launcher.registry'] = 'lua/launcher/registry.lua'
    }
}
test = {
    type = 'busted',
}
