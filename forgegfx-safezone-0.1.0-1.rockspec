package = "forgegfx-safezone"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/lyknjharod-oss/forgegfx-safezone.git",
   tag = "v0.1.0"
}
description = {
   summary = 'Safe-zone bounding checks and WCAG contrast helpers for 16:9 Roblox thumbnails and 1:1 game icons.',
   detailed = 'Resolution preset definitions, asymmetric mobile UI badge safe-zone checks, and WCAG luminance contrast helpers for 1920x1080 (16:9) game thumbnails and 512x512 (1:1) game icons. Built alongside ForgeGFX (https://forgegfx.org/). Independent tool, not affiliated with Roblox Corporation.',
   homepage = "https://forgegfx.org/",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      forgegfx_safezone = "lua/forgegfx_safezone.lua"
   }
}
