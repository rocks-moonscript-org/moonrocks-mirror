rockspec_format = "3.0"
package = "titan-gpu"
version = "0.1.1-1"
source = {
   url = "git+https://github.com/mascarenhas/titan-gpu.git",
   tag = "v0.1.1",
}
description = {
   summary = "Portable 2D/3D GPU rendering for Titan, with zero-copy titan-cui viewports",
   detailed = [[
The gpu.* modules: an SDL3-GPU-style API (devices, buffers, textures, samplers,
shaders, immutable pipelines, render targets, scoped passes, std140 uniform
blocks) over OpenGL 3.3 core or OpenGL ES 3, every entry point resolved at run
time through the loader of whoever owns the context: the provider links no GL,
EGL or window-system library. Includes gpu.math (column-major matrices for GL
clip space, isometric projection), gpu.mesh (procedural meshes), gpu.batch (a
dynamic 2D/isometric sprite and polygon batcher) and gpu.cui (devices on a
titan-cui Context and Viewports showing what they render in a CUI canvas with
no pixel copies). A program that does not import gpu.cui loads no CUI module.
The browser companion is the separate titan-gpu-browser rock.
]],
   homepage = "https://github.com/mascarenhas/titan-gpu",
   license = "MIT",
}
-- titan-cui is a run-time dependency, not only a build one: gpu.cui in the installed provider
-- imports cui, and a binary rock is not rebuilt on the user's machine.
dependencies = {
   "lua ~> 5.5",
   "titan >= 0.6.6, < 0.7",
   "titan-cui >= 0.3.0, < 0.4",
}

-- scripts/build_gpu.lua holds all build logic; TITAN_BUILD_PROFILE and TITAN_JOBS pass through
-- the environment of `luarocks make`/`install`. `stage` copies the provider into dist/modules,
-- which titan-install publishes. The installed titan-cui provider is found in the same tree.
build = {
   type = "command",
   build_command = '"$(LUA)" scripts/build_gpu.lua build --titanc "$(SCRIPTS_DIR)/titanc" --output build/rock',
   install_command = '"$(LUA)" scripts/build_gpu.lua stage --from build/rock --to "$(PREFIX)"',
   platforms = {
      windows = {
         build_command = '"$(LUA)" scripts\\build_gpu.lua build --titanc "$(SCRIPTS_DIR)\\titanc.exe" --output build\\rock',
         install_command = '"$(LUA)" scripts\\build_gpu.lua stage --from build\\rock --to "$(PREFIX)"',
      },
   },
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
