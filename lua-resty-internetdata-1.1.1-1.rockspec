package = "lua-resty-internetdata"
version = "1.1.1-1"
source = {
    url = "git+https://github.com/internetdata/lua-resty-internetdata.git",
    tag = "v1.1.1",
}
description = {
    summary = "Look up every visitor's IP address with InternetData: country, network, company, VPN, proxy and Tor",
    detailed = [[
        The official InternetData library for OpenResty. It looks up every visitor before their request reaches your
        app, hands the app their country, network and company in request headers, and can refuse visitors by any of
        those, or by whether they come through a VPN, a proxy or Tor.
    ]],
    homepage = "https://github.com/internetdata/lua-resty-internetdata",
    license = "MIT",
}
dependencies = {
    "lua >= 5.1",
    "lua-resty-http >= 0.17.1",
}
build = {
    type = "builtin",
    modules = {
        ["resty.internetdata"] = "lib/resty/internetdata.lua",
    },
}
