rockspec_format = "3.0"
package = "luaping"
version = "1.3.0-1"
source = {
   url = "git+https://github.com/OneLuaPro/luaping.git",
   tag = "v1.3.0"
}
description = {
   summary = "The missing ping command for Lua",
   detailed = [[
      luaping sends an ICMP echo request to an IPv4 address, an IPv6 address or
      a hostname and returns whether the reply came and how long it took. It
      works on Windows and Linux.
   ]],
   homepage = "https://github.com/OneLuaPro/luaping",
   issues_url = "https://github.com/OneLuaPro/luaping/issues",
   license = "MIT",
   labels = { "ping", "icmp", "network", "ipv6" }
}
supported_platforms = { "linux", "windows" }
dependencies = {
   "lua >= 5.1, < 5.6"
}
build = {
   type = "builtin",
   copy_directories = {},
   modules = {
      luaping = {
         sources = { "src/luaping.c", "src/ping_linux.c" },
         defines = { "LUAPING_VERSION=1.3.0" }
      }
   },
   platforms = {
      windows = {
         modules = {
            luaping = {
               sources = { "src/luaping.c", "src/ping_windows.c" },
               libraries = { "iphlpapi", "ws2_32" }
            }
         }
      }
   }
}
