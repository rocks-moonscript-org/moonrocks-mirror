package = "ab-sample-size-planner"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/ab-sample-size-planner.git",
   tag = "v1.0.0"
}
description = {
   summary = "Sample size per variant for an A/B test on a rate, with days needed at your send volume.",
   detailed = "Lua library and command line: from a baseline rate, relative lifts you want to detect and the z values you choose, compute the sample size per variant with the two-proportion normal approximation, the total across variants and, with a daily send volume, the days needed. Offline, no dependencies, looks up no z values.",
   homepage = "https://www.onegtmlab.dev/tool-directory/compare/instantly-vs-plusvibe",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["ab_sample_size_planner"] = "ab_sample_size_planner/init.lua"
   },
   install = {
      bin = { ["ab-sample-size-planner"] = "bin/ab-sample-size-planner" }
   }
}
