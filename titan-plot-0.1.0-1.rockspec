rockspec_format = "3.0"
package = "titan-plot"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/mascarenhas/titan-plot.git",
   tag = "v0.1.0",
}
description = {
   summary = "Pure-Titan archival SVG scientific plotting and PNG raster library",
   detailed = [[
titan-plot provides pure-Titan, zero-I/O, zero-FFI archival SVG scientific
plotting (plot, plot.color, plot.theme, plot.scale, plot.png) built solely on
Titan's math and string standard libraries. Features multi-panel grid layouts,
linear and base-10 log scales (forward and reversed), locale-immune decimal
formatting, Cohen-Sutherland and Sutherland-Hodgman 2D geometric clipping, row-RLE
heatmaps, scoped gradient colorbars, inset sub-panels, witness callout cards,
Archival Light and Observatory Dark themes, and a pure-Titan RFC 2083 PNG +
Base64 raster encoder targeting Native and WebAssembly.
The browser companion is the separate titan-plot-browser rock.
]],
   homepage = "https://github.com/mascarenhas/titan-plot",
   license = "MIT",
}
dependencies = {
   "lua ~> 5.5",
   "titan >= 0.7.4, < 0.8",
}

build = {
   type = "command",
   build_command = '"$(LUA)" scripts/build_plot.lua build --titanc "$(SCRIPTS_DIR)/titanc" --output build/rock',
   install_command = '"$(LUA)" scripts/build_plot.lua stage --from build/rock --to "$(PREFIX)"',
   platforms = {
      windows = {
         build_command = '"$(LUA)" scripts\\build_plot.lua build --titanc "$(SCRIPTS_DIR)\\titanc.exe" --output build\\rock',
         install_command = '"$(LUA)" scripts\\build_plot.lua stage --from build\\rock --to "$(PREFIX)"',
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
