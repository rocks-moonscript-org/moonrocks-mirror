package = "personalized-song-gift"
version = "0.1.0-1"
source = { url = "https://gitlab.com/daniel7dat/personalized-song-gift-sdks/-/archive/v0.1.0/personalized-song-gift-sdks-v0.1.0.tar.gz", dir = "personalized-song-gift-sdks-v0.1.0/lua" }
description = {
  summary = "Custom song gift brief validator and deep-link builder.",
  detailed = "A personalized song gift with their name in the chorus, written from your story. Hear two versions free in minutes at https://personalized-song-gift.com/.",
  homepage = "https://personalized-song-gift.com/",
  license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = { type = "builtin", modules = { ["personalized_song_gift"] = "src/songgift.lua" } }
