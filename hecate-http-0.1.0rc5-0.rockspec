rockspec_format = "3.0"
package = "hecate-http"
version = "0.1.0rc5-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-http.git",
  tag = "0.1.0rc5-0",
}

description = {
  summary = "HTTP/1.1 server and client with a message model following RFC 9110 semantics.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-net",
  "hecate-json",
  "hecate-log",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.http"] = "src/hecate/http/init.lua",
    ["hecate.http.client"] = "src/hecate/http/client.lua",
    ["hecate.http.content"] = "src/hecate/http/content.lua",
    ["hecate.http.cookie"] = "src/hecate/http/cookie.lua",
    ["hecate.http.date"] = "src/hecate/http/date.lua",
    ["hecate.http.errors"] = "src/hecate/http/errors.lua",
    ["hecate.http.fields"] = "src/hecate/http/fields.lua",
    ["hecate.http.form"] = "src/hecate/http/form.lua",
    ["hecate.http.grammar"] = "src/hecate/http/grammar.lua",
    ["hecate.http.handshake_stream"] = "src/hecate/http/handshake_stream.lua",
    ["hecate.http.internal.client_connection"] = "src/hecate/http/internal/client_connection.lua",
    ["hecate.http.internal.client_exchange"] = "src/hecate/http/internal/client_exchange.lua",
    ["hecate.http.internal.client_pool"] = "src/hecate/http/internal/client_pool.lua",
    ["hecate.http.internal.client_redirect"] = "src/hecate/http/internal/client_redirect.lua",
    ["hecate.http.internal.server_connection"] = "src/hecate/http/internal/server_connection.lua",
    ["hecate.http.internal.server_options"] = "src/hecate/http/internal/server_options.lua",
    ["hecate.http.internal.server_response"] = "src/hecate/http/internal/server_response.lua",
    ["hecate.http.media_type"] = "src/hecate/http/media_type.lua",
    ["hecate.http.multipart"] = "src/hecate/http/multipart.lua",
    ["hecate.http.options"] = "src/hecate/http/options.lua",
    ["hecate.http.parser"] = "src/hecate/http/parser.lua",
    ["hecate.http.problem"] = "src/hecate/http/problem.lua",
    ["hecate.http.request"] = "src/hecate/http/request.lua",
    ["hecate.http.response"] = "src/hecate/http/response.lua",
    ["hecate.http.serve_request"] = "src/hecate/http/serve_request.lua",
    ["hecate.http.server"] = "src/hecate/http/server.lua",
    ["hecate.http.status"] = "src/hecate/http/status.lua",
    ["hecate.http.url"] = "src/hecate/http/url.lua",
    ["hecate.http.wire"] = "src/hecate/http/wire.lua",
  },
}
