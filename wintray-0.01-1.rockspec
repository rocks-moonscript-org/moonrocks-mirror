rockspec_format = "3.0"
package = "wintray"
version = "0.01-1"
source = {
  url = "git+https://github.com/RuchirChawdhry/wintray.git",
  tag = "v0.01"
}
description = {
  summary = "Native Windows notification-area icons and menus for Lua",
  detailed = [[WinTray wraps Win32 notification-area APIs in a small Lua C extension.
Create system tray icons, native popup menus, tooltips and balloons, and receive events
without running a second Lua VM. Works with a matching Lua runtime and Windows SDK.]],
  homepage = "https://ruchirchawdhry.github.io/wintray/",
  license = "MIT"
}
supported_platforms = { "windows" }
dependencies = { "lua >= 5.4, < 5.5" }
build = {
  type = "builtin",
  modules = {
    wintray = {
      sources = {"src/wintray_core.c", "src/wintray_lua.c"},
      libraries = {"shell32", "user32", "ole32", "gdi32"},
      defines = {"_CRT_SECURE_NO_WARNINGS"}
    }
  },
  copy_directories = {"docs", "examples", "types"},
  install = { conf = { "LICENSE" } }
}
