package = "oisigma-drawdown"
version = "0.1.0-1"
source = {
   url = "https://github.com/oisigma/oisigma-drawdown-lua/archive/refs/tags/v0.1.0.tar.gz"
}
description = {
   summary = "Descriptive drawdown severity histogram and time-under-water calculator by Oisigma.",
   detailed = [[
      Lua companion to the free public TradingView indicator Drawdown Severity Histogram [oisigma]
      (https://www.tradingview.com/script/W2UDFbGc-Drawdown-Severity-Histogram-oisigma/).
      Counts completed peak-to-trough-to-new-peak drawdown episodes, depth percentiles, and
      time-under-water duration while tracking the open drawdown separately.
      Strictly descriptive, not predictive. Research & empirical proof: https://oisigma.com/proof
      and https://oisigma.com/paper.
   ]],
   homepage = "https://oisigma.com",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["oisigma_drawdown"] = "oisigma_drawdown.lua"
   }
}
