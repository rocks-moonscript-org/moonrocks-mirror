package = "vidogrid-studio"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/lyknjharod-oss/vidogrid-studio.git",
   tag = "v0.1.0"
}
description = {
   summary = "Shot-duration clamping, 6-ratio viewport geometry, and upfront credit reservation with failed-run refund math for AI video pipelines.",
   detailed = "Independent studio utility for Vido Grid AI (https://vidogridai.video/), not affiliated with VidoGrid (vidogrid.ai).",
   homepage = "https://vidogridai.video/",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      vidogrid_studio = "lua/vidogrid_studio.lua"
   }
}
