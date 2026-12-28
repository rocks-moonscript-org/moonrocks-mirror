rockspec_format = "3.0"
package = "dbml-ls"
version = "0.1.0-1"

source = {
  url = "git+https://github.com/fillipe-gsm/dbml-ls.git",
  tag = "v0.1.0",
}

description = {
  summary = "DBML Language Server in Lua",
  detailed = [[
A Database Markup Language (DBML) language server written in Lua 5.4.
It is editor-agnostic and speaks the Language Server Protocol over
stdin/stdout.
]],
  homepage = "https://github.com/fillipe-gsm/dbml-ls",
  issues_url = "https://github.com/fillipe-gsm/dbml-ls/issues",
  license = "MIT",
  maintainer = "Fillipe Goulart",
  labels = { "language server", "dbml", "lsp" },
}

dependencies = {
  "lua >= 5.4",
}

test_dependencies = {
  "busted >= 2.0",
}

test = {
  type = "busted",
}

build = {
  type = "builtin",
  modules = {
    ["dbml.analysis"] = "src/dbml/analysis.lua",
    ["dbml.cli"] = "src/dbml/cli.lua",
    ["dbml.completion"] = "src/dbml/completion.lua",
    ["dbml.definition"] = "src/dbml/definition.lua",
    ["dbml.diagnostics"] = "src/dbml/diagnostics.lua",
    ["dbml.document"] = "src/dbml/document.lua",
    ["dbml.formatter"] = "src/dbml/formatter.lua",
    ["dbml.hover"] = "src/dbml/hover.lua",
    ["dbml.json"] = "src/dbml/json.lua",
    ["dbml.lexer"] = "src/dbml/lexer.lua",
    ["dbml.log"] = "src/dbml/log.lua",
    ["dbml.occurrences"] = "src/dbml/occurrences.lua",
    ["dbml.parser"] = "src/dbml/parser.lua",
    ["dbml.ref"] = "src/dbml/ref.lua",
    ["dbml.references"] = "src/dbml/references.lua",
    ["dbml.rename"] = "src/dbml/rename.lua",
    ["dbml.resolve"] = "src/dbml/resolve.lua",
    ["dbml.rpc"] = "src/dbml/rpc.lua",
    ["dbml.server"] = "src/dbml/server.lua",
    ["dbml.symbols"] = "src/dbml/symbols.lua",
    ["dbml.targets"] = "src/dbml/targets.lua",
    ["dbml.types"] = "src/dbml/types.lua",
    ["dbml.vendor.dkjson"] = "src/dbml/vendor/dkjson.lua",
  },
  install = {
    bin = {
      "bin/dbml-ls",
    },
  },
}
