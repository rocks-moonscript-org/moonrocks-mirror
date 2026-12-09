rockspec_format = "3.0"
package = "hecate-test"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-test.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "xUnit test framework running inside the reactor: cases, suites, fixtures, assertions, in-process HTTP client, contract conformance, property-based testing, coverage.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-schema",
  "hecate-http",
  "hecate-container",
  "hecate-kernel",
  "hecate-json",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.test"] = "src/hecate/test/init.lua",
    ["hecate.test.assertions"] = "src/hecate/test/assertions.lua",
    ["hecate.test.case"] = "src/hecate/test/case.lua",
    ["hecate.test.client"] = "src/hecate/test/client.lua",
    ["hecate.test.coverage"] = "src/hecate/test/coverage.lua",
    ["hecate.test.diff"] = "src/hecate/test/diff.lua",
    ["hecate.test.discovery"] = "src/hecate/test/discovery.lua",
    ["hecate.test.failure"] = "src/hecate/test/failure.lua",
    ["hecate.test.fixture"] = "src/hecate/test/fixture.lua",
    ["hecate.test.generate"] = "src/hecate/test/generate.lua",
    ["hecate.test.invalid"] = "src/hecate/test/invalid.lua",
    ["hecate.test.examples"] = "src/hecate/test/examples.lua",
    ["hecate.test.line_coverage"] = "src/hecate/test/line_coverage.lua",
    ["hecate.test.main"] = "src/hecate/test/main.lua",
    ["hecate.test.parallel"] = "src/hecate/test/parallel.lua",
    ["hecate.test.pattern_text"] = "src/hecate/test/pattern_text.lua",
    ["hecate.test.property"] = "src/hecate/test/property.lua",
    ["hecate.test.reporters.ansi"] = "src/hecate/test/reporters/ansi.lua",
    ["hecate.test.reporters.console"] = "src/hecate/test/reporters/console.lua",
    ["hecate.test.reporters.json_lines"] = "src/hecate/test/reporters/json_lines.lua",
    ["hecate.test.reporters.junit"] = "src/hecate/test/reporters/junit.lua",
    ["hecate.test.reporters.multi"] = "src/hecate/test/reporters/multi.lua",
    ["hecate.test.reporters.options"] = "src/hecate/test/reporters/options.lua",
    ["hecate.test.reporters.select"] = "src/hecate/test/reporters/select.lua",
    ["hecate.test.reporters.tap"] = "src/hecate/test/reporters/tap.lua",
    ["hecate.test.reporters.terminal"] = "src/hecate/test/reporters/terminal.lua",
    ["hecate.test.runner"] = "src/hecate/test/runner.lua",
    ["hecate.test.selection"] = "src/hecate/test/selection.lua",
    ["hecate.test.settings"] = "src/hecate/test/settings.lua",
    ["hecate.test.stages"] = "src/hecate/test/stages.lua",
  },
}
