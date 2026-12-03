rockspec_format = "3.0"
package = "aptologia"
version = "0.1.0-1"
source = {
  url = "git+https://github.com/elbroker/aptologia-lua.git",
  tag = "v0.1.0",
}
description = {
  summary = "Catálogo y lector CSV de los datos abiertos de vivienda en Colombia de Aptología",
  detailed = [[
    54 datasets abiertos (CC BY 4.0) de arriendo, venta, índices, temas de mercado y catastro de
    Colombia, con la URL exacta de cada dataset y cada CSV en aptologia.com y un parser CSV sin dependencias.
  ]],
  homepage = "https://www.aptologia.com/datos",
  license = "MIT",
  maintainer = "Aptología <mauro@aptologia.com>",
  labels = { "opendata", "csv", "colombia" },
}
dependencies = { "lua >= 5.1" }
build = {
  type = "builtin",
  modules = {
    ["aptologia"] = "aptologia/init.lua",
    ["aptologia.catalog"] = "aptologia/catalog.lua",
  },
}
