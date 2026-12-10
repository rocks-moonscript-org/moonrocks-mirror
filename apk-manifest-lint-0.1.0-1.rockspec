rockspec_format = "3.0"
package = "apk-manifest-lint"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/visualcraft-lab/apk-manifest-lint-lua.git",
   tag = "v0.1.0",
}
description = {
   summary = "Zero-dependency Lua validator for Android APK/AAB and WebView wrapper manifests",
   detailed = [[
Zero-dependency Lua module for pre-build validation of Android APK/AAB and
WebView wrapper manifests: applicationId rules, Java keyword detection,
Google Play versionCode/versionName bounds, minSdk/targetSdk checks,
permission auditing, cleartext HTTP policy checks, and deep-link validation.

Online web-to-Android packaging reference: https://wrapmyweb.com/
   ]],
   homepage = "https://wrapmyweb.com/",
   issues_url = "https://github.com/visualcraft-lab/apk-manifest-lint-lua/issues",
   maintainer = "VisualCraft Lab <wzzhang96@gmail.com>",
   license = "MIT",
   labels = { "android", "apk", "manifest", "webview", "validator" },
}
dependencies = {
   "lua >= 5.1",
}
build = {
   type = "builtin",
   modules = {
      ["apk_manifest_lint"] = "src/apk_manifest_lint.lua",
   },
}
