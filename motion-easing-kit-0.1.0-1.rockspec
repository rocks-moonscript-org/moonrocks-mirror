rockspec_format = "3.0"
package = "motion-easing-kit"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/framekit-lab/motion-easing-kit-lua.git",
   tag = "v0.1.0",
}
description = {
   summary = "Zero-dependency Lua library for 2D motion graphics easing, springs, and frame timecodes",
   detailed = [[
Zero-dependency Lua module for deterministic 2D motion graphics timing:
cubic-bezier easing curves, damped spring interpolation, frame/second and
HH:MM:SS:FF timecode conversion, keyframe track sampling, and smooth rank
interpolation for animated charts.

Online 2D motion graphics reference: https://motionclipai.com/
   ]],
   homepage = "https://motionclipai.com/",
   issues_url = "https://github.com/framekit-lab/motion-easing-kit-lua/issues",
   maintainer = "FrameKit Lab <zhongchang90@gmail.com>",
   license = "MIT",
   labels = { "animation", "easing", "bezier", "motion", "timecode" },
}
dependencies = {
   "lua >= 5.1",
}
build = {
   type = "builtin",
   modules = {
      ["motion_easing_kit"] = "src/motion_easing_kit.lua",
   },
}
