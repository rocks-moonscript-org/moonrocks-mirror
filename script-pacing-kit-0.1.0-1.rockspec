rockspec_format = "3.0"
package = "script-pacing-kit"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/framekit-lab/script-pacing-kit-lua.git",
   tag = "v0.1.0",
}
description = {
   summary = "Zero-dependency Lua library for long-form video script timing, SRT/VTT captions, and storyboard shot pacing",
   detailed = [[
Zero-dependency Lua module for long-form narration script timing: word-count
to WPM duration estimation, SRT and WebVTT timestamp formatting, readable
caption line chunking, and storyboard shot beat planning.

Online long-form faceless video reference: https://sagacut.com/
   ]],
   homepage = "https://sagacut.com/",
   issues_url = "https://github.com/framekit-lab/script-pacing-kit-lua/issues",
   maintainer = "FrameKit Lab <zhongchang90@gmail.com>",
   license = "MIT",
   labels = { "video", "subtitles", "srt", "storyboard", "pacing" },
}
dependencies = {
   "lua >= 5.1",
}
build = {
   type = "builtin",
   modules = {
      ["script_pacing_kit"] = "src/script_pacing_kit.lua",
   },
}
