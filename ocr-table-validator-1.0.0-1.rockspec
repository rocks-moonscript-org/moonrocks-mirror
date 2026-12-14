rockspec_format = "3.0"
package = "ocr-table-validator"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/wumuzi918-del/ocr-table-validator.git",
   tag = "v1.0.0"
}
description = {
   summary = "Deterministic Lua utility for validating OCR-extracted financial trial balances and spreadsheet tables",
   detailed = [[
      Lightweight pure-Lua verification helper for reconciling OCR-extracted
      CSV/Excel tables against row-level debit/credit invariants and column
      checksums. Designed to pair with layout-aware table-to-Excel pipelines
      (https://imagetoexcel.io/), browser-based online OCR
      (https://imagetoexcel.io/online-ocr), and visual image-to-text capture
      (https://imagetoexcel.io/image-to-text).
   ]],
   homepage = "https://imagetoexcel.io/",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["ocr_table_validator"] = "src/ocr_table_validator.lua"
   }
}
