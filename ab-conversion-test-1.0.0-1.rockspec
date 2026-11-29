package = "ab-conversion-test"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/ab-conversion-test.git",
   tag = "v1.0.0"
}
description = {
   summary = "Two-proportion z-test for an A/B test on conversion rate.",
   detailed = "Lua library and command line: give visitors and conversions for variants A and B, get both rates, the lift, the z score, a two-sided p-value and a significant or not verdict at the alpha you choose (default 0.05). Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/conversion-rate",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["ab_conversion_test"] = "ab_conversion_test/init.lua"
   },
   install = {
      bin = { ["ab-conversion-test"] = "bin/ab-conversion-test" }
   }
}
