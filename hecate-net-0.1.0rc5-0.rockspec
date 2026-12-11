rockspec_format = "3.0"
package = "hecate-net"
version = "0.1.0rc5-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-net.git",
  tag = "0.1.0rc5-0",
}

description = {
  summary = "TCP/UDP streams, DNS resolution, buffered readers/writers and TLS, all suspending transparently.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.net"] = "src/hecate/net/init.lua",
    ["hecate.net.buffered_reader"] = "src/hecate/net/buffered_reader.lua",
    ["hecate.net.buffered_writer"] = "src/hecate/net/buffered_writer.lua",
    ["hecate.net.dns"] = "src/hecate/net/dns.lua",
    ["hecate.net.errors"] = "src/hecate/net/errors.lua",
    ["hecate.net.pipe"] = "src/hecate/net/pipe.lua",
    ["hecate.net.pipe_listener"] = "src/hecate/net/pipe_listener.lua",
    ["hecate.net.pipe_stream"] = "src/hecate/net/pipe_stream.lua",
    ["hecate.net.stream"] = "src/hecate/net/stream.lua",
    ["hecate.net.tcp"] = "src/hecate/net/tcp.lua",
    ["hecate.net.tcp_listener"] = "src/hecate/net/tcp_listener.lua",
    ["hecate.net.tcp_stream"] = "src/hecate/net/tcp_stream.lua",
    ["hecate.net.tls"] = "src/hecate/net/tls.lua",
    ["hecate.net.tls_stream"] = "src/hecate/net/tls_stream.lua",
    ["hecate.net.udp"] = "src/hecate/net/udp.lua",
    ["hecate.net.udp_socket"] = "src/hecate/net/udp_socket.lua",
  },
}
