rockspec_format = "3.0"
package = "duoplus-market-notes"
version = "0.1.2-1"
source = {
   url = "https://github.com/DogeMKT/duoplus-seller-notes/archive/refs/tags/v0.1.2.tar.gz",
}
description = {
   summary = "Weekly device-isolation notes for small multi-storefront sellers: six shops, one cloud phone per shop, one clean IP per shop",
   detailed = [[
A tiny Lua helper for sellers who run several storefronts from one laptop.
It keeps the storefront -> device -> IP mapping honest with three functions:
six_store_catalog(), collisions(stores) and weekly_report(stores).

The weekly audit: six phones online (one per shop), six different exit IPs,
no repeated device slot or IP slot, rotate the model of the oldest shop once a
month. Written after moving two TikTok Shop, two Shopee, one Amazon and one
Etsy store onto one cloud-phone fleet.

Seller guide: https://www.duoplus.net/share/market
   ]],
   homepage = "https://www.duoplus.net/share/market",
   license = "MIT",
}
dependencies = {
   "lua >= 5.1",
}
build = {
   type = "builtin",
   modules = {
      duoplus_market_notes = "duoplus_market_notes.lua",
   },
}
