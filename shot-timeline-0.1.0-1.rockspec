package = "shot-timeline"
version = "0.1.0-1"
source = {
  url = "https://github.com/musevideoai/shot-timeline-lua/archive/refs/tags/v0.1.0.tar.gz",
  dir = "shot-timeline-lua-0.1.0"
}
description = {
  summary = "Look up source clips and local frame offsets in a video edit",
  detailed = [[Build a frame index from clip lengths and pairwise crossfades.
Query any output frame to find its one or two active clips in logarithmic time.
Uses plain Lua and does not read or decode media.]],
  homepage = "https://muse-video.ai/",
  license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = { type = "builtin", modules = { shot_timeline = "shot_timeline.lua" } }
