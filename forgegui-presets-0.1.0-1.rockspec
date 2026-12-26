package = "forgegui-presets"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/lyknjharod-oss/forgegui-presets.git",
   tag = "v0.1.0"
}
description = {
   summary = 'Genre visual style tokens and multi-resolution typography scaling for 1080p, 720p, and 512x512 game graphics.',
   detailed = 'Normalized coordinate resolvers and genre visual style tokens (Obby, Simulator, Tycoon, Horror, RPG) for scaling title text overlays consistently across 1920x1080 thumbnails, 512x512 game icons, and 1280x720 video covers. Built alongside Forge GUI (https://forgegui.im/). Independent tool, not affiliated with Roblox Corporation.',
   homepage = "https://forgegui.im/",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      forgegui_presets = "lua/forgegui_presets.lua"
   }
}
