rockspec_format = "3.0"
package = "hecate-kernel"
version = "0.1.0rc5-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-kernel.git",
  tag = "0.1.0rc5-0",
}

description = {
  summary = "The application: feature modules, controllers, route modules, filters (chain of responsibility), problem details, lifecycle, workers and graceful shutdown.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-net",
  "hecate-log",
  "hecate-http",
  "hecate-router",
  "hecate-schema",
  "hecate-openapi",
  "hecate-container",
  "hecate-config",
  "hecate-json",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.kernel"] = "src/hecate/kernel/init.lua",
    ["hecate.kernel.application"] = "src/hecate/kernel/application.lua",
    ["hecate.kernel.chain"] = "src/hecate/kernel/chain.lua",
    ["hecate.kernel.contract"] = "src/hecate/kernel/contract.lua",
    ["hecate.kernel.controller"] = "src/hecate/kernel/controller.lua",
    ["hecate.kernel.cors"] = "src/hecate/kernel/cors.lua",
    ["hecate.kernel.dispatcher"] = "src/hecate/kernel/dispatcher.lua",
    ["hecate.kernel.errors"] = "src/hecate/kernel/errors.lua",
    ["hecate.kernel.input"] = "src/hecate/kernel/input.lua",
    ["hecate.kernel.listening"] = "src/hecate/kernel/listening.lua",
    ["hecate.kernel.logging"] = "src/hecate/kernel/logging.lua",
    ["hecate.kernel.modules"] = "src/hecate/kernel/modules.lua",
    ["hecate.kernel.problem"] = "src/hecate/kernel/problem.lua",
    ["hecate.kernel.problems"] = "src/hecate/kernel/problems.lua",
    ["hecate.kernel.results"] = "src/hecate/kernel/results.lua",
    ["hecate.kernel.route"] = "src/hecate/kernel/route.lua",
    ["hecate.kernel.routes"] = "src/hecate/kernel/routes.lua",
    ["hecate.kernel.routing"] = "src/hecate/kernel/routing.lua",
    ["hecate.kernel.supervisor"] = "src/hecate/kernel/supervisor.lua",
  },
}
