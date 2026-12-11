rockspec_format = "3.0"
package = "titan-gpu-browser"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/mascarenhas/titan-gpu.git",
   tag = "v0.1.0",
}
description = {
   summary = "Browser (WebAssembly) provider of the titan-gpu modules",
   detailed = [[
The gpu.* modules of titan-gpu for titanc --target browser: the same API over a
borrowed WebGL2RenderingContext, called through titan.browser reflection and its
bounded zero-copy sinks, with no custom JavaScript imports. Installs the browser
gpu.a and the generated grant manifests gpu/webgl.bindings.mjs (the WebGL2 calls
gpu draws with) and gpu/capture.bindings.mjs (readPixels, opt-in) into the Titan
browser SDK. This is a source rock compiled against the installed titan-browser
and titan-cui-browser: reinstall it after upgrading either. Building it needs
the toolchain every titan-browser build needs (wasi-sdk 34).
]],
   homepage = "https://github.com/mascarenhas/titan-gpu",
   license = "MIT",
}
dependencies = {
   "lua ~> 5.5",
   "titan-gpu == 0.1.0",
   "titan-browser >= 0.6.5, < 0.7",
   "titan-cui-browser >= 0.3.0, < 0.4",
}

-- The build profile is the browser SDK's own unless TITAN_BUILD_PROFILE says otherwise;
-- WASI_SDK_PATH and TITAN_JOBS pass through. `stage-browser` copies gpu.a and the manifests
-- into dist/browser/, which titan-install publishes below lib/titan-browser/0.6/.
build = {
   type = "command",
   build_command = '"$(LUA)" scripts/build_gpu.lua build --target browser --titanc "$(SCRIPTS_DIR)/titanc" --output build/rock-browser',
   install_command = '"$(LUA)" scripts/build_gpu.lua stage-browser --from build/rock-browser --to "$(PREFIX)/dist/browser"',
   platforms = {
      windows = {
         build_command = '"$(LUA)" scripts\\build_gpu.lua build --target browser --titanc "$(SCRIPTS_DIR)\\titanc.exe" --output build\\rock-browser',
         install_command = '"$(LUA)" scripts\\build_gpu.lua stage-browser --from build\\rock-browser --to "$(PREFIX)\\dist\\browser"',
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
