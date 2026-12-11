rockspec_format = "3.0"
package = "hecate-reactor"
version = "0.1.0rc5-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-reactor.git",
  tag = "0.1.0rc5-0",
}

description = {
  summary = "The reactor over libuv (luv): coroutine scheduler, futures, structured concurrency, synchronisation primitives, timers, signals, processes, file system, network transport (TCP, UDP, pipes, DNS), ambient context, `offload`.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "luv >= 1.53.0, < 1.54",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.reactor"] = "src/hecate/reactor/init.lua",
    ["hecate.reactor.channel"] = "src/hecate/reactor/channel.lua",
    ["hecate.reactor.channel_operation"] = "src/hecate/reactor/channel_operation.lua",
    ["hecate.reactor.condition"] = "src/hecate/reactor/condition.lua",
    ["hecate.reactor.dns"] = "src/hecate/reactor/dns.lua",
    ["hecate.reactor.fs"] = "src/hecate/reactor/fs.lua",
    ["hecate.reactor.future"] = "src/hecate/reactor/future.lua",
    ["hecate.reactor.instant"] = "src/hecate/reactor/instant.lua",
    ["hecate.reactor.internal.context"] = "src/hecate/reactor/internal/context.lua",
    ["hecate.reactor.internal.environment"] = "src/hecate/reactor/internal/environment.lua",
    ["hecate.reactor.internal.transfer"] = "src/hecate/reactor/internal/transfer.lua",
    ["hecate.reactor.internal.uv_call"] = "src/hecate/reactor/internal/uv_call.lua",
    ["hecate.reactor.internal.waitq"] = "src/hecate/reactor/internal/waitq.lua",
    ["hecate.reactor.ipc"] = "src/hecate/reactor/ipc.lua",
    ["hecate.reactor.monitor"] = "src/hecate/reactor/monitor.lua",
    ["hecate.reactor.mutex"] = "src/hecate/reactor/mutex.lua",
    ["hecate.reactor.offload"] = "src/hecate/reactor/offload.lua",
    ["hecate.reactor.permit"] = "src/hecate/reactor/permit.lua",
    ["hecate.reactor.pipe"] = "src/hecate/reactor/pipe.lua",
    ["hecate.reactor.primitives"] = "src/hecate/reactor/primitives.lua",
    ["hecate.reactor.process"] = "src/hecate/reactor/process.lua",
    ["hecate.reactor.reactor"] = "src/hecate/reactor/reactor.lua",
    ["hecate.reactor.scope"] = "src/hecate/reactor/scope.lua",
    ["hecate.reactor.semaphore"] = "src/hecate/reactor/semaphore.lua",
    ["hecate.reactor.signal"] = "src/hecate/reactor/signal.lua",
    ["hecate.reactor.system"] = "src/hecate/reactor/system.lua",
    ["hecate.reactor.tcp"] = "src/hecate/reactor/tcp.lua",
    ["hecate.reactor.udp"] = "src/hecate/reactor/udp.lua",
  },
}
