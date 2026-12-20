rockspec_format = '3.0'
package = 'prom'
version = '0.1-1'

source = {
  url = 'git+https://github.com/mischief/prom.git',
  tag = 'v0.1',
}

description = {
  summary = 'Prometheus metrics for Lua, without I/O',
  detailed = [[
prom makes and reads the Prometheus text exposition format (0.0.4) in
one file with no dependencies and no I/O. It has counters, gauges,
histograms, labels, gauges read at scrape time and collectors.
]],
  homepage = 'https://github.com/mischief/prom',
  license = 'ISC',
  labels = { 'prometheus', 'metrics' },
}

dependencies = {
  'lua >= 5.4',
}

build = {
  type = 'builtin',
  modules = {
    prom = 'prom.lua',
  },
}
