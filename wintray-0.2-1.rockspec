rockspec_format = "3.0"
package = "wintray"
version = "0.2-1"
source = {
  url = "git+https://github.com/RuchirChawdhry/wintray.git",
  tag = "v0.2"
}
description = {
  summary = "Native Windows notification-area icons and menus for Lua",
  detailed = [[WinTray wraps Win32 notification-area APIs in a small Lua C extension.
Create system tray icons, native popup menus, tooltips and balloons, and receive events
without running a second Lua VM. Includes a pure-Lua wintray.app ergonomic layer.
Works with Lua 5.1 (LuaJIT), 5.4 and 5.5 on Windows with a matching runtime and SDK.]],
  homepage = "https://ruchirchawdhry.github.io/wintray/",
  license = "MIT"
}
supported_platforms = { "windows" }
dependencies = { "lua >= 5.1, < 5.6" }
build = {
  type = "builtin",
  modules = {
    wintray = {
      sources = {"src/wintray_core.c", "src/wintray_lua.c"},
      libraries = {"shell32", "user32", "ole32", "gdi32"},
      defines = {"_CRT_SECURE_NO_WARNINGS"}
    }
  },
  install = {
    lua = {
      ["wintray.app"] = "lua/wintray/app.lua"
    },
    conf = { "LICENSE" }
  },
  copy_directories = {"docs", "examples", "types"}
}
