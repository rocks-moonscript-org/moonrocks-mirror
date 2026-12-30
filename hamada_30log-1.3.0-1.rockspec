package = "hamada_30log"
version = "1.3.0-1"
source = {
   url = "https://github.com/MohamedAmr26/30log/archive/refs/tags/v1.3.0-1.tar.gz",
   dir = "30log-1.3.0-1"
}
description = {
  summary = "30 lines library for object orientation",
  detailed = [[
    30log, in extenso "30 Lines Of Goodness" is a minified library
    for object-orientation in Lua. It features named (and unnamed) classes,
    single inheritance and provides basic support for mixins.]],
  homepage = "http://yonaba.github.io/30log",
  license = "MIT <http://www.opensource.org/licenses/mit-license.php>"
}
dependencies = {"lua >= 5.1"}
build = {
  type = "builtin",
  modules = {
    ["hamada_30log"] = "30log.lua",
  }
}
