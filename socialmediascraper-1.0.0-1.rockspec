package = "socialmediascraper"
version = "1.0.0-1"
source = {
  url = "git+https://github.com/ningmeng8517-spec/socialmediascraper-lua.git",
  tag = "v1.0.0"
}
description = {
  summary = "Official Lua client for Social Media Scraper (https://socialmediascraper.org/)",
  detailed = "Lightweight Lua client helper for Social Media Scraper — 197 public social media data APIs across 25 platforms.",
  homepage = "https://socialmediascraper.org/",
  license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = {
  type = "builtin",
  modules = {
    socialmediascraper = "src/socialmediascraper.lua"
  }
}
