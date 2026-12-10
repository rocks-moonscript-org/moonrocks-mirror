package = "luroa-pricing"
version = "0.1.0-1"
source = {
   url = "https://gitlab.com/senthillai/luroa-sdks/-/archive/v0.5.0/luroa-sdks-v0.5.0.tar.gz",
   dir = "luroa-sdks-v0.5.0/packages/lua-pricing"
}
description = {
   summary = "Luroa flat-rate plan advisor and live pricing.md spec constants for Lua.",
   detailed = [[
Unlimited AI video & image generator on paid plans: print-sharp pictures and videos that come back with their own sound, and no counter ticking while you work.
Zero-dependency Lua helper for Luroa (https://luroa.ai/) and unlimited AI video generator with sound workflows (https://luroa.ai/unlimited-ai-video-generator). Live pricing contract: https://luroa.ai/pricing.md.
   ]],
   homepage = "https://luroa.ai/unlimited-ai-video-generator",
   license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = {
   type = "builtin",
   modules = { ["luroa_pricing"] = "luroa_pricing.lua" }
}
