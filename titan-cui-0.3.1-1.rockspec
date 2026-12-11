rockspec_format = "3.0"
package = "titan-cui"
version = "0.3.1-1"
source = {
   url = "git+https://github.com/mascarenhas/titan-cui.git",
   tag = "v0.3.1",
}
description = {
   summary = "Titan bindings and typed high-level models for CUI, an immediate-mode C99 GUI library",
   detailed = [[
Header-free cui.* modules for native desktop windows, built from vendored CUI
with titanc alone: no CMake and no WebAssembly toolchain. On Linux and the
BSDs programs choose a headless backend, or Wayland and X11 when their headers
were found at build time, when the window opens; macOS uses Cocoa and
Windows Win32. Includes pure-Titan typed model modules (cui.views, cui.kanban,
cui.forms, cui.commands), core hand-written bindings (cui, cui.app,
cui.layout, cui.theme, cui.draw, cui.icons, cui.files, cui.hud), and the eleven
component modules generated from CUI's catalog (cui.controls, cui.inputs,
cui.navigation, cui.overlay, cui.data, cui.charts, cui.planning, cui.devtools,
cui.ai, cui.instruments, cui.social). The browser companion is the separate
titan-cui-browser rock.
]],
   homepage = "https://cui.titan-lang.dev",
   license = "MIT",
}
dependencies = {
   "lua ~> 5.5",
   "titan >= 0.6.5, < 0.7",
}

-- The provider's logical modules are listed in scripts/cui_sources.lua; the
-- build script reads them from there. CUI_PLATFORM (linux by default on Linux;
-- x11, wayland or headless for a single backend), CUI_LINUX_CFLAGS,
-- CUI_X11_CFLAGS/CUI_X11_LIBS, PKG_CONFIG_PATH, TITAN_BUILD_PROFILE and
-- TITAN_JOBS pass through the environment of `luarocks make`/`install`.
-- `stage` copies the provider into dist/modules (published by titan-install)
-- and the license texts of everything the provider embeds into the rock's
-- directory (licenses/, LICENSE, THIRD_PARTY_NOTICES.md).
build = {
   type = "command",
   build_command = '"$(LUA)" scripts/build_cui.lua build --titanc "$(SCRIPTS_DIR)/titanc" --output build/rock',
   install_command = '"$(LUA)" scripts/build_cui.lua stage --from build/rock --to "$(PREFIX)"',
   platforms = {
      windows = {
         build_command = '"$(LUA)" scripts\\build_cui.lua build --titanc "$(SCRIPTS_DIR)\\titanc.exe" --output build\\rock',
         install_command = '"$(LUA)" scripts\\build_cui.lua stage --from build\\rock --to "$(PREFIX)"',
      },
   },
   -- Installed into the rock directory so the manual, the agent skill and the
   -- example programs ship with the provider.
   copy_directories = {
      "doc",
      "examples",
      "skills",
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
