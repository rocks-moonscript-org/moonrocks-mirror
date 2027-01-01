rockspec_format = '3.0'
package = 'diver-utils'
version = '0.2.0-1'
source = {
    url = 'git+https://github.com/qompassai/luarocks.git',
    dir = 'luarocks/utils',
}
description = {
    summary = 'Diver foundations: shared utility library (utils.* incl. completion, options and the platform helper), tools.*, perf.*.',
    homepage = 'https://github.com/qompassai/luarocks',
    license = 'Apache-2.0',
}
dependencies = {
    'lua >= 5.1',
    'coxpcall',
}
test_dependencies = {
    'busted >= 2.0',
}
build = {
    type = 'builtin',
    modules = {
        ['perf'] = 'lua/perf/init.lua',
        ['perf.autocmd_cost'] = 'lua/perf/autocmd_cost.lua',
        ['perf.event_loop_lag'] = 'lua/perf/event_loop_lag.lua',
        ['tools'] = 'lua/tools/init.lua',
        ['tools.video'] = 'lua/tools/video.lua',
        ['utils'] = 'lua/utils/init.lua',
        ['utils.autopairs'] = 'lua/utils/autopairs.lua',
        ['utils.calendar'] = 'lua/utils/calendar.lua',
        ['utils.completion'] = 'lua/utils/completion/init.lua',
        ['utils.completion.cache'] = 'lua/utils/completion/cache.lua',
        ['utils.completion.context'] = 'lua/utils/completion/context.lua',
        ['utils.completion.limits'] = 'lua/utils/completion/limits.lua',
        ['utils.completion.matcher'] = 'lua/utils/completion/matcher.lua',
        ['utils.completion.sources.lsp'] = 'lua/utils/completion/sources/lsp.lua',
        ['utils.ddx'] = 'lua/utils/ddx.lua',
        ['utils.encoder'] = 'lua/utils/encoder.lua',
        ['utils.gated_commands'] = 'lua/utils/gated_commands.lua',
        ['utils.git'] = 'lua/utils/git.lua',
        ['utils.hledger'] = 'lua/utils/hledger.lua',
        ['utils.json'] = 'lua/utils/json.lua',
        ['utils.notify'] = 'lua/utils/notify.lua',
        ['utils.options'] = 'lua/utils/options/init.lua',
        ['utils.options.buffer'] = 'lua/utils/options/buffer.lua',
        ['utils.options.global'] = 'lua/utils/options/global.lua',
        ['utils.options.globals'] = 'lua/utils/options/globals.lua',
        ['utils.options.window'] = 'lua/utils/options/window.lua',
        ['utils.outline'] = 'lua/utils/outline.lua',
        ['utils.platform'] = 'lua/utils/platform.lua',
        ['utils.rpc'] = 'lua/utils/rpc.lua',
        ['utils.shell'] = 'lua/utils/shell.lua',
        ['utils.snippets'] = 'lua/utils/snippets.lua',
        ['utils.sync'] = 'lua/utils/sync.lua',
        ['utils.table_toggle'] = 'lua/utils/table_toggle.lua',
        ['utils.tmux'] = 'lua/utils/tmux.lua',
        ['utils.toolmgr'] = 'lua/utils/toolmgr.lua',
        ['utils.yankring'] = 'lua/utils/yankring.lua'
    }
}
test = {
    type = 'busted',
}
