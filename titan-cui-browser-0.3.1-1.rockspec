rockspec_format = "3.0"
package = "titan-cui-browser"
version = "0.3.1-1"
source = {
   url = "git+https://github.com/mascarenhas/titan-cui.git",
   tag = "v0.3.1",
}
description = {
   summary = "Browser (WebAssembly) provider of the titan-cui modules",
   detailed = [[
The cui.* modules of titan-cui for titanc --target browser: CUI drawn with
WebGL 2 or a Canvas 2D software fallback through titan.browser, with no custom
JavaScript imports. Includes the pure-Titan typed model modules (cui.views,
cui.kanban, cui.forms, cui.commands), core hand-written bindings (cui,
cui.app, cui.layout, cui.theme, cui.draw, cui.icons, cui.web), and the eleven
generated component modules (cui.controls, cui.inputs, cui.navigation,
cui.overlay, cui.data, cui.charts, cui.planning, cui.devtools, cui.ai,
cui.instruments, cui.social). Installs the browser cui.a, the generated
bindings modules and the license texts into the Titan browser SDK. This is a
source rock compiled against the installed titan-browser: reinstall it after
upgrading titan-browser. Building it needs the toolchain every titan-browser
build needs (wasi-sdk 34); the native rock, titan-cui, never does.
]],
   homepage = "https://cui.titan-lang.dev",
   license = "MIT",
}
dependencies = {
   "lua ~> 5.5",
   "titan-cui == 0.3.1",
   "titan-browser >= 0.6.5, < 0.7",
}

-- The browser modules are listed in scripts/cui_sources.lua (browser_roots).
-- The build profile is the browser SDK's own (lib/titan-browser/0.6/build-profile)
-- unless TITAN_BUILD_PROFILE says otherwise; WASI_SDK_PATH and TITAN_JOBS pass
-- through. `stage-browser` copies cui.a into dist/browser/ and the bindings
-- modules and license texts into dist/browser/cui/, which titan-install publishes
-- below lib/titan-browser/0.6/.
build = {
   type = "command",
   build_command = '"$(LUA)" scripts/build_cui.lua build --target browser --titanc "$(SCRIPTS_DIR)/titanc" --output build/rock-browser',
   install_command = '"$(LUA)" scripts/build_cui.lua stage-browser --from build/rock-browser --to "$(PREFIX)/dist/browser"',
   platforms = {
      windows = {
         build_command = '"$(LUA)" scripts\\build_cui.lua build --target browser --titanc "$(SCRIPTS_DIR)\\titanc.exe" --output build\\rock-browser',
         install_command = '"$(LUA)" scripts\\build_cui.lua stage-browser --from build\\rock-browser --to "$(PREFIX)\\dist\\browser"',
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
