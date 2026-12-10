package = "luroa-mcp"
version = "0.1.0-1"
source = {
   url = "https://gitlab.com/senthillai/luroa-sdks/-/archive/v0.4.0/luroa-sdks-v0.4.0.tar.gz",
   dir = "luroa-sdks-v0.4.0/packages/lua-mcp"
}
description = {
   summary = "Unlimited AI video & image generator on paid plans: print-sharp pictures and videos that come back with their own sound, and no counter ticking while you work.",
   detailed = [[
Unlimited AI video & image generator on paid plans: print-sharp pictures and videos that come back with their own sound, and no counter ticking while you work.

Zero-dependency Lua MCP tool manifest and prompt brief builder for Luroa unlimited AI image generator (https://luroa.ai/unlimited-ai-image-generator), GPT Image 2.6 (1K/2K/4K), GPT Image 2.5 editing, and MiniMax H3 native-audio video (https://luroa.ai/unlimited-ai-video-generator).

References:
- Unlimited AI Image Generator: https://luroa.ai/unlimited-ai-image-generator
- Image to Video with Sound: https://luroa.ai/image-to-video-with-sound
- Pricing Spec: https://luroa.ai/pricing.md
- LLMs Index: https://luroa.ai/llms.txt
- Studio Home: https://luroa.ai/
]],
   homepage = "https://luroa.ai/unlimited-ai-image-generator",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["luroa.mcp"] = "src/luroa/mcp.lua"
   }
}
