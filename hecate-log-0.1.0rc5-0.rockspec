rockspec_format = "3.0"
package = "hecate-log"
version = "0.1.0rc5-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-log.git",
  tag = "0.1.0rc5-0",
}

description = {
  summary = "Structured logging with RFC 5424 severities, per-scope context and pluggable sinks.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-json",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.log"] = "src/hecate/log/init.lua",
    ["hecate.log.async_sink"] = "src/hecate/log/async_sink.lua",
    ["hecate.log.console_sink"] = "src/hecate/log/console_sink.lua",
    ["hecate.log.file_sink"] = "src/hecate/log/file_sink.lua",
    ["hecate.log.internal.ambient"] = "src/hecate/log/internal/ambient.lua",
    ["hecate.log.internal.severity"] = "src/hecate/log/internal/severity.lua",
    ["hecate.log.json_lines_sink"] = "src/hecate/log/json_lines_sink.lua",
    ["hecate.log.limited_sink"] = "src/hecate/log/limited_sink.lua",
    ["hecate.log.logger"] = "src/hecate/log/logger.lua",
    ["hecate.log.memory_sink"] = "src/hecate/log/memory_sink.lua",
    ["hecate.log.record"] = "src/hecate/log/record.lua",
    ["hecate.log.secret"] = "src/hecate/log/secret.lua",
    ["hecate.log.severity"] = "src/hecate/log/severity.lua",
  },
}
