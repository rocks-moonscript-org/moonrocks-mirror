rockspec_format = "3.0"
package = "live2d-psd-lint"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/framekit-lab/live2d-psd-lint-lua.git",
   tag = "v0.1.0",
}
description = {
   summary = "Zero-dependency Lua library for validating Live2D Cubism PSD layer manifests, symmetry pairing, and rig readiness",
   detailed = [[
Zero-dependency Lua module for validating Live2D Cubism PSD layer manifests
before rigging: canonical 7-part group validation, _L/_R anatomical symmetry
pairing checks, essential rig layer coverage scoring (0-100), and layer hygiene
diagnostics (duplicates, invalid names, excessive nesting depth, zero opacity,
and zero-dimension layers).

Online Live2D layer splitting reference: https://makevtuber.com/live2d-layer-splitter
   ]],
   homepage = "https://makevtuber.com/live2d-layer-splitter",
   issues_url = "https://github.com/framekit-lab/live2d-psd-lint-lua/issues",
   maintainer = "FrameKit Lab",
   license = "MIT",
   labels = { "live2d", "psd", "vtuber", "lint", "rigging" },
}
dependencies = {
   "lua >= 5.1",
}
build = {
   type = "builtin",
   modules = {
      ["live2d_psd_lint"] = "src/live2d_psd_lint.lua",
   },
}
