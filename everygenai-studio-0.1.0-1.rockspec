package = "everygenai-studio"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/lyknjharod-oss/everygenai-studio.git",
   tag = "v0.1.0"
}
description = {
   summary = 'Capability registry, aspect-ratio normalizer, and backoff helper for multi-model AI video and image workflows.',
   detailed = 'Lightweight utility library for validating aspect ratios, reference image counts, and polling intervals across multi-model AI video and image pipelines. Independent utility for EveryGenAI Studio (https://everygenai.studio/), not affiliated with Everygen (everygen.ai).',
   homepage = "https://everygenai.studio/",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      everygenai_studio = "lua/everygenai_studio.lua"
   }
}
