local release = "0.0.2"
rockspec_format = "3.0"
package = "nextssl"
version = release .. "-1"
source = {
   url = "https://github.com/QudsLab/NextSSL/releases/download/v" .. release .. "/nextssl-lua-" .. release .. ".tar.gz",
   dir = "nextssl-lua-" .. release,
}
description = {
   summary = "NextSSL (Next Superset Security Library): open archive of cryptographic algorithms, post-quantum first",
   detailed = "Calls the NextSSL C ABI through the LuaJIT FFI (or the cffi-lua rock on other Lua versions). On first use the native library of the same release is downloaded from the GitHub release and checked against its SHA256SUMS. Early development, not audited.",
   homepage = "https://github.com/QudsLab/NextSSL",
   issues_url = "https://github.com/QudsLab/NextSSL/issues",
   license = "Apache-2.0",
   labels = { "cryptography", "ffi", "security" },
}
dependencies = { "lua >= 5.1" }
build = {
   type = "builtin",
   modules = {
      ["nextssl"] = "nextssl/init.lua",
      ["nextssl.abi"] = "nextssl/abi.lua",
   },
}
