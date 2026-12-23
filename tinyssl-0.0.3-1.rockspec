local release = "0.0.3"
rockspec_format = "3.0"
package = "tinyssl"
version = release .. "-1"
source = {
   url = "https://github.com/QudsLab/NextSSL/releases/download/tinyssl-v" .. release .. "/tinyssl-lua-" .. release .. ".tar.gz",
   dir = "tinyssl-lua-" .. release,
}
description = {
   summary = "TinySSL (Tiny Super Secure Layer): small post-quantum TLS 1.3 and crypto library",
   detailed = "Calls the NextSSL C ABI of TinySSL through the LuaJIT FFI (or the cffi-lua rock on other Lua versions). The native library comes with the rock; nothing is downloaded at run time. Early development, not audited.",
   homepage = "https://github.com/QudsLab/NextSSL",
   issues_url = "https://github.com/QudsLab/NextSSL/issues",
   license = "Apache-2.0",
   labels = { "cryptography", "ffi", "security", "tls" },
}
dependencies = { "lua >= 5.1" }
build = {
   type = "builtin",
   modules = {
      ["tinyssl"] = "tinyssl/init.lua",
      ["tinyssl.abi"] = "tinyssl/abi.lua",
   },
   copy_directories = { "licenses" },
   platforms = {
      linux = { install = { lib = {
         ["tinyssl.linux_x64"] = "native/libtinyssl-linux-x64.so",
         ["tinyssl.linux_arm64"] = "native/libtinyssl-linux-arm64.so"
      } } },
      windows = { install = { lib = {
         ["tinyssl.windows_x64"] = "native/tinyssl-windows-x64.dll",
         ["tinyssl.windows_arm64"] = "native/tinyssl-windows-arm64.dll"
      } } },
      macosx = { install = { lib = {
         ["tinyssl.macos_arm64"] = "native/libtinyssl-macos-arm64.dylib"
      } } }
   },
}
