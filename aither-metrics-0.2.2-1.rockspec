rockspec_format = "3.0"
package = "aither-metrics"
version = "0.2.2-1"
source = {
    url = "git+https://github.com/watashi-00/aither-extensions.git",
    tag = "metrics-v0.2.2",
    dir = "aither-extensions/metrics"
}
description = {
    summary = "Prometheus metrics extension for the Aither Runtime (Aither only)",
    detailed = "Official metrics extension for the Aither Runtime. "
        .. "This package only works when loaded as an extension inside "
        .. "Aither; it is not a standalone Lua library and does not serve "
        .. "metrics by itself. Install Aither first from "
        .. "https://github.com/watashi-00/Aither, install this rock into a "
        .. "Lua 5.5 tree, and enable dev.aither.metrics through the "
        .. "Runtime LuaRocks source. The extension aggregates Aither "
        .. "observability events into bounded counters and renders "
        .. "Prometheus text exposition for the host application to serve. "
        .. "Java users generate the typed interface during the build with "
        .. "the Aither Maven plugin; JavaScript users load the extension and "
        .. "call runtime.extensionInterface or generate types from "
        .. "readExtensionDeclaration.",
    homepage = "https://github.com/watashi-00/aither-extensions/tree/main/metrics",
    issues_url = "https://github.com/watashi-00/aither-extensions/issues",
    license = "Apache-2.0",
    labels = { "aither", "metrics", "prometheus", "observability" }
}
dependencies = {
    "lua >= 5.5, < 5.6"
}
build = {
    type = "builtin",
    modules = {
        ["aither.extensions.metrics"] = "init.lua",
        ["aither.extensions.metrics.manifest"] = "manifest.lua",
        ["aither.extensions.metrics.functions"] = "functions.lua",
        ["aither_metrics.config"] = "aither_metrics/config.lua"
    }
}
