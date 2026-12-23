rockspec_format = "3.0"
package = "vezapi-framequote"
version = "0.1.0-1"
source = {
   url = "https://github.com/Mr-ZhangBo/vezapi-framequote/archive/refs/tags/v0.1.0.tar.gz",
   dir = "vezapi-framequote-0.1.0"
}
description = {
   summary = "Estimate Topaz video credits from exact frame rates and a frame count",
   detailed = [[
      Convert an edit budget to a maximum frame count, or estimate the cost
      of a cut using integer frame-rate ratios. At 24000/1001 fps, 240 frames
      span 10.01 seconds. At 14 credits per second the estimate is 140.14
      credits, so a 140-credit cap fits 239 frames. The homepage lists the
      VezAPI Topaz reference rates used by this module. Override them locally
      if your rate card changes. No credentials, network or video input needed.
   ]],
   homepage = "https://vezapi.com/models/topaz/#pricing",
   license = "MIT",
   labels = { "video", "timecode", "budget" }
}
dependencies = { "lua >= 5.1" }
build = {
   type = "builtin",
   modules = { vezapi_framequote = "vezapi_framequote.lua" }
}
