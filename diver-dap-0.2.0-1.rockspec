rockspec_format = '3.0'
package = 'diver-dap'
version = '0.2.0-1'
source = {
    url = 'git+https://github.com/qompassai/luarocks.git',
    dir = 'luarocks/dap',
}
description = {
    summary = 'Diver DAP suite: dap.* session engine, adapters, store, lifecycle and integrations (Moonwalk, phlow).',
    homepage = 'https://github.com/qompassai/luarocks',
    license = 'Apache-2.0',
}
dependencies = {
    'lua >= 5.1',
}
test_dependencies = {
    'busted >= 2.0',
}
build = {
    type = 'builtin',
    modules = {
        ['dap'] = 'lua/config/core/dap/init.lua',
        ['dap._cmds'] = 'lua/config/core/dap/_cmds.lua',
        ['dap.adapters.moonwalk'] = 'lua/config/core/dap/adapters/moonwalk.lua',
        ['dap.async'] = 'lua/config/core/dap/async.lua',
        ['dap.backend'] = 'lua/config/core/dap/backend.lua',
        ['dap.breakpoints'] = 'lua/config/core/dap/breakpoints.lua',
        ['dap.cortex-debug'] = 'lua/config/core/dap/cortex-debug.lua',
        ['dap.dap'] = 'lua/config/core/dap/dap.lua',
        ['dap.entity'] = 'lua/config/core/dap/entity.lua',
        ['dap.ext.autocompl'] = 'lua/config/core/dap/ext/autocompl.lua',
        ['dap.ext.vscode'] = 'lua/config/core/dap/ext/vscode.lua',
        ['dap.firefox'] = 'lua/config/core/dap/firefox.lua',
        ['dap.gdb'] = 'lua/config/core/dap/gdb.lua',
        ['dap.integrations.moonwalk'] = 'lua/config/core/dap/integrations/moonwalk.lua',
        ['dap.integrations.phlow'] = 'lua/config/core/dap/integrations/phlow.lua',
        ['dap.lifecycle'] = 'lua/config/core/dap/lifecycle.lua',
        ['dap.lldb'] = 'lua/config/core/dap/lldb.lua',
        ['dap.lldb-dap'] = 'lua/config/core/dap/lldb-dap.lua',
        ['dap.log'] = 'lua/config/core/dap/log.lua',
        ['dap.probe-rs'] = 'lua/config/core/dap/probe-rs.lua',
        ['dap.progress'] = 'lua/config/core/dap/progress.lua',
        ['dap.registry'] = 'lua/config/core/dap/registry/init.lua',
        ['dap.registry.discovery'] = 'lua/config/core/dap/registry/discovery.lua',
        ['dap.repl'] = 'lua/config/core/dap/repl.lua',
        ['dap.rpc'] = 'lua/config/core/dap/rpc.lua',
        ['dap.session'] = 'lua/config/core/dap/session.lua',
        ['dap.store'] = 'lua/config/core/dap/store/init.lua',
        ['dap.store.common'] = 'lua/config/core/dap/store/common.lua',
        ['dap.store.postgresql'] = 'lua/config/core/dap/store/postgresql.lua',
        ['dap.store.schema'] = 'lua/config/core/dap/store/schema.lua',
        ['dap.store.sqlite'] = 'lua/config/core/dap/store/sqlite.lua',
        ['dap.ui'] = 'lua/config/core/dap/ui.lua',
        ['dap.ui.widgets'] = 'lua/config/core/dap/ui/widgets.lua',
        ['dap.utils'] = 'lua/config/core/dap/utils.lua'
    }
}
test = {
    type = 'busted',
}
