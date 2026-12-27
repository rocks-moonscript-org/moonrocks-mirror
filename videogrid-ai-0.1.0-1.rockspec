package = "videogrid-ai"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/lyknjharod-oss/videogrid-ai.git",
   tag = "v0.1.0"
}
description = {
   summary = "Video target-bitrate calculator, container preset validator, and upfront multi-model AI video credit estimator.",
   detailed = "Independent AI video and image studio utility for Video Grid AI (https://videogrid-ai.com/), not affiliated with third-party model providers.",
   homepage = "https://videogrid-ai.com/",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      videogrid_ai = "lua/videogrid_ai.lua"
   }
}
