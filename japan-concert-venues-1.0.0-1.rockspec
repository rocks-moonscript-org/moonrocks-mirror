package = "japan-concert-venues"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/sparrowwwwwww/JapanConcertVenues.git",
   tag = "1.0.0"
}
description = {
   summary = "Japan 5-Dome and Arena concert venue metadata and konbini ticket pickup compatibility reference",
   detailed = [[
      Zero-dependency reference dataset for Japan's five flagship concert stadium domes
      (Tokyo Dome, Kyocera Dome Osaka, Vantelin Dome Nagoya, Mizuho PayPay Dome Fukuoka,
      and Daiwa House Premist Dome Sapporo), major arena rail transit lines, and 7-Eleven,
      Lawson Loppi, and FamilyMart concert ticket pickup compatibility maintained by TIXVOY
      (https://tixvoy.com/en).
   ]],
   homepage = "https://tixvoy.com/en",
   issues_url = "https://tixvoy.com/en/shows",
   maintainer = "TIXVOY Research <sparrow@tixvoy.com>",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {}
}
