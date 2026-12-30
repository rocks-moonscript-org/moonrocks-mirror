package = "best-tempmail"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/mbilalawan926-sys/best-tempmail-lua.git",
   tag = "v1.0.0",
}
description = {
   summary = "Disposable email inboxes for automated tests: wait for the signup email, get the code or the link.",
   homepage = "https://best-tempmail.com/api",
   license = "MIT",
}
dependencies = {
   "lua >= 5.3",
   "luasocket >= 3.0",
   "luasec >= 1.0",
   "lua-cjson >= 2.1",
}
build = {
   type = "builtin",
   modules = {
      best_tempmail = "src/best_tempmail.lua",
   },
}
