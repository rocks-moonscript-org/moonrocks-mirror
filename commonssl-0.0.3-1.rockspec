local release = "0.0.3"
rockspec_format = "3.0"
package = "commonssl"
version = release .. "-1"
source = {
   url = "https://github.com/QudsLab/NextSSL/releases/download/commonssl-v" .. release .. "/commonssl-lua-" .. release .. ".tar.gz",
   dir = "commonssl-lua-" .. release,
}
description = {
   summary = "CommonSSL (Common Standard Security Library): standard post-quantum TLS 1.3 and crypto library",
   detailed = "Calls the NextSSL C ABI of CommonSSL through the LuaJIT FFI (or the cffi-lua rock on other Lua versions). The native library comes with the rock; nothing is downloaded at run time. Early development, not audited.",
   homepage = "https://github.com/QudsLab/NextSSL",
   issues_url = "https://github.com/QudsLab/NextSSL/issues",
   license = "Apache-2.0",
   labels = { "cryptography", "ffi", "security", "tls" },
}
dependencies = { "lua >= 5.1" }
build = {
   type = "builtin",
   modules = {
      ["commonssl"] = "commonssl/init.lua",
      ["commonssl.abi"] = "commonssl/abi.lua",
   },
   copy_directories = { "licenses" },
   platforms = {
      linux = { install = { lib = {
         ["commonssl.linux_x64"] = "native/libcommonssl-linux-x64.so",
         ["commonssl.linux_arm64"] = "native/libcommonssl-linux-arm64.so"
      } } },
      windows = { install = { lib = {
         ["commonssl.windows_x64"] = "native/commonssl-windows-x64.dll",
         ["commonssl.windows_arm64"] = "native/commonssl-windows-arm64.dll"
      } } },
      macosx = { install = { lib = {
         ["commonssl.macos_arm64"] = "native/libcommonssl-macos-arm64.dylib"
      } } }
   },
}
