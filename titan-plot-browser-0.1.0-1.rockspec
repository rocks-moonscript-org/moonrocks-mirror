rockspec_format = "3.0"
package = "titan-plot-browser"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/mascarenhas/titan-plot.git",
   tag = "v0.1.0",
}
description = {
   summary = "Browser (WebAssembly) provider of the titan-plot modules",
   detailed = [[
The plot.* modules of titan-plot compiled for titanc --target browser: 100%
pure Titan (math and string only, zero C/FFI, zero browser JS imports).
Installs plot.a and its cross-module inline recipe companion plot.a.ttin into
the Titan browser SDK. Reinstall after upgrading titan-browser.
]],
   homepage = "https://github.com/mascarenhas/titan-plot",
   license = "MIT",
}
dependencies = {
   "lua ~> 5.5",
   "titan-plot == 0.1.0",
   "titan-browser >= 0.7.4, < 0.8",
}

build = {
   type = "command",
   build_command = '"$(LUA)" scripts/build_plot.lua build --target browser --titanc "$(SCRIPTS_DIR)/titanc" --output build/rock-browser',
   install_command = '"$(LUA)" scripts/build_plot.lua stage-browser --from build/rock-browser --to "$(PREFIX)/dist/browser"',
   platforms = {
      windows = {
         build_command = '"$(LUA)" scripts\\build_plot.lua build --target browser --titanc "$(SCRIPTS_DIR)\\titanc.exe" --output build\\rock-browser',
         install_command = '"$(LUA)" scripts\\build_plot.lua stage-browser --from build\\rock-browser --to "$(PREFIX)\\dist\\browser"',
      },
   },
}

hooks = {
   post_install = '"$(SCRIPTS_DIR)/titan-install" --path "$(PREFIX)"',
   platforms = {
      windows = {
         post_install = '"$(SCRIPTS_DIR)\\titan-install.bat" --path "$(PREFIX)"',
      },
   },
}
