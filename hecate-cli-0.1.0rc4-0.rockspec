rockspec_format = "3.0"
package = "hecate-cli"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-cli.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "The `hecate` command: toolchains, projects, dependencies (LuaRocks), development server, tests, contracts, documentation, migrations, scaffolding, packaging.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-log",
  "hecate-json",
  "hecate-schema",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.cli"] = "src/hecate/cli/init.lua",
    ["hecate.cli.app"] = "src/hecate/cli/app.lua",
    ["hecate.cli.commands"] = "src/hecate/cli/commands/init.lua",
    ["hecate.cli.commands.add"] = "src/hecate/cli/commands/add.lua",
    ["hecate.cli.commands.completion"] = "src/hecate/cli/commands/completion.lua",
    ["hecate.cli.commands.contract"] = "src/hecate/cli/commands/contract.lua",
    ["hecate.cli.commands.doc"] = "src/hecate/cli/commands/doc.lua",
    ["hecate.cli.commands.doctor"] = "src/hecate/cli/commands/doctor.lua",
    ["hecate.cli.commands.generate_compose"] = "src/hecate/cli/commands/generate_compose.lua",
    ["hecate.cli.commands.generate_meta"] = "src/hecate/cli/commands/generate_meta.lua",
    ["hecate.cli.commands.generate_systemd"] = "src/hecate/cli/commands/generate_systemd.lua",
    ["hecate.cli.commands.generate_workflow"] = "src/hecate/cli/commands/generate_workflow.lua",
    ["hecate.cli.commands.install"] = "src/hecate/cli/commands/install.lua",
    ["hecate.cli.commands.new"] = "src/hecate/cli/commands/new.lua",
    ["hecate.cli.commands.outdated"] = "src/hecate/cli/commands/outdated.lua",
    ["hecate.cli.commands.package"] = "src/hecate/cli/commands/package.lua",
    ["hecate.cli.commands.remove"] = "src/hecate/cli/commands/remove.lua",
    ["hecate.cli.commands.run"] = "src/hecate/cli/commands/run.lua",
    ["hecate.cli.commands.serve"] = "src/hecate/cli/commands/serve.lua",
    ["hecate.cli.commands.tests"] = "src/hecate/cli/commands/tests.lua",
    ["hecate.cli.commands.update"] = "src/hecate/cli/commands/update.lua",
    ["hecate.cli.commands.version"] = "src/hecate/cli/commands/version.lua",
    ["hecate.cli.completion"] = "src/hecate/cli/completion.lua",
    ["hecate.cli.constraint"] = "src/hecate/cli/constraint.lua",
    ["hecate.cli.digest"] = "src/hecate/cli/digest.lua",
    ["hecate.cli.doctor"] = "src/hecate/cli/doctor.lua",
    ["hecate.cli.installer"] = "src/hecate/cli/installer.lua",
    ["hecate.cli.internal.digest_backend"] = "src/hecate/cli/internal/digest_backend.lua",
    ["hecate.cli.internal.digest_backend_digest"] = "src/hecate/cli/internal/digest_backend_digest.lua",
    ["hecate.cli.internal.interpreter"] = "src/hecate/cli/internal/interpreter.lua",
    ["hecate.cli.internal.line_diff"] = "src/hecate/cli/internal/line_diff.lua",
    ["hecate.cli.internal.lua_text"] = "src/hecate/cli/internal/lua_text.lua",
    ["hecate.cli.internal.lua_tokens"] = "src/hecate/cli/internal/lua_tokens.lua",
    ["hecate.cli.internal.manifest_change"] = "src/hecate/cli/internal/manifest_change.lua",
    ["hecate.cli.internal.project_environment"] = "src/hecate/cli/internal/project_environment.lua",
    ["hecate.cli.internal.project_process"] = "src/hecate/cli/internal/project_process.lua",
    ["hecate.cli.lockfile"] = "src/hecate/cli/lockfile.lua",
    ["hecate.cli.luarocks"] = "src/hecate/cli/luarocks.lua",
    ["hecate.cli.main"] = "src/hecate/cli/main.lua",
    ["hecate.cli.manifest"] = "src/hecate/cli/manifest.lua",
    ["hecate.cli.manifest_edit"] = "src/hecate/cli/manifest_edit.lua",
    ["hecate.cli.parser"] = "src/hecate/cli/parser.lua",
    ["hecate.cli.resolution"] = "src/hecate/cli/resolution.lua",
    ["hecate.cli.runner"] = "src/hecate/cli/runner.lua",
    ["hecate.cli.serve"] = "src/hecate/cli/serve.lua",
    ["hecate.cli.templates"] = "src/hecate/cli/templates/init.lua",
    ["hecate.cli.templates.compose"] = "src/hecate/cli/templates/compose.lua",
    ["hecate.cli.templates.workflows"] = "src/hecate/cli/templates/workflows.lua",
  },
}
