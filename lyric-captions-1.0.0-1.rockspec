rockspec_format = "3.0"
package = "lyric-captions"
version = "1.0.0-1"
source = {
  url = "https://raw.githubusercontent.com/Joey-hard/lyric-video-maker/8506cda1af84db4955545ee42bb1cdbf20f8e618/lyric_captions.lua",
  dir = "."
}
description = {
  summary = "Parse LRC timestamps and look up the current lyric during playback",
  detailed = [[A pure Lua module for line-synced lyrics. Expand repeated timestamps, apply an offset, and find the last line that has started with a binary search.

local lrc = require("lyric_captions")
local lines = lrc.parse("[00:02.50]Hello", -100)
local cue = lrc.at(lines, 2500)
if cue then print(cue.text) end]],
  homepage = "https://lyricvideomaker.app/",
  license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = { type = "builtin", modules = { lyric_captions = "lyric_captions.lua" } }
