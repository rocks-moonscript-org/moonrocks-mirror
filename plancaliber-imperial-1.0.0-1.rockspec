rockspec_format = "3.0"
package = "plancaliber-imperial"
version = "1.0.0-1"
source = {
   url = "https://www.plancaliber.com/packages/plancaliber-imperial-1.0.0.tar.gz",
   dir = "plancaliber-imperial-1.0.0"
}
description = {
   summary = "US 1/4-inch = 1'-0\" floor plan scale, blueprint sheet sizing, IRC R507.6 deck cantilever, and rafter geometry helpers by PlanCaliber.",
   detailed = [[
      Lightweight pure-Lua US residential imperial geometry helpers for 1/4"=1'-0" floor plan scaling,
      11x17 / 18x24 / 24x36 sheet sizing, IRC Table R507.6 L/4 deck cantilever limits, and rafter run-pitch math.
      Try the free browser 2D/3D CAD Studio, 40 US templates, and 50 live IRC code calculators at
      https://www.plancaliber.com/ and https://www.plancaliber.com/calculators.
      Preliminary US space-planning and estimating reference only; verify dimensions, structural loads,
      property lines, and local building codes with your AHJ and qualified professionals before construction.
   ]],
   homepage = "https://www.plancaliber.com/blueprint-dxf-maker",
   license = "MIT",
   issues_url = "https://www.plancaliber.com/refunds"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      plancaliber_imperial = "plancaliber_imperial.lua"
   }
}
