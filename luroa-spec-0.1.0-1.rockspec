package = "luroa-spec"
version = "0.1.0-1"
source = {
   url = "https://gitlab.com/senthillai/luroa-sdks/-/archive/v0.2.3/luroa-sdks-v0.2.3.tar.gz",
   dir = "luroa-sdks-v0.2.3/packages/lua"
}
description = {
   summary = "Unlimited AI video & image generator on paid plans: print-sharp pictures and videos that come back with their own sound, and no counter ticking while you work.",
   detailed = [[
Unlimited AI video & image generator on paid plans: print-sharp pictures and videos that come back with their own sound, and no counter ticking while you work.

Luroa (https://luroa.ai/) combines GPT Image 2.6 (1K/2K/4K up to 3840x2160 and 4096x4096), GPT Image 2.5 localized edits, and MiniMax H3 (480p/768p, 4-15s clips, 8 aspect ratios, synchronized native audio) on flat-rate unlimited paid plans.

References:
- Pricing: https://luroa.ai/pricing.md
- AI Index: https://luroa.ai/llms.txt
- Free tools: https://luroa.ai/free/extract-frames-from-video, https://luroa.ai/free/trim-video, https://luroa.ai/free/mp4-to-gif, https://luroa.ai/free/video-to-mp3
]],
   homepage = "https://luroa.ai/",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["luroa.spec"] = "src/luroa/spec.lua"
   }
}
