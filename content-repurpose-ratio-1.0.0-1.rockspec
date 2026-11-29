package = "content-repurpose-ratio"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/content-repurpose-ratio.git",
   tag = "v1.0.0"
}
description = {
   summary = "Count how many pieces were derived from each original content asset.",
   detailed = "Lua library and command line: from a CSV of asset_id, kind and derived_from, report the repurpose ratio (derived pieces per original), the direct children, all descendants and longest chain per original, the originals never repurposed, and the derived pieces by kind. It reads your list and judges nothing about quality. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/growth-playbooks/claude-code-for-marketing",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["content_repurpose_ratio"] = "content_repurpose_ratio/init.lua"
   },
   install = {
      bin = { ["content-repurpose-ratio"] = "bin/content-repurpose-ratio" }
   }
}
