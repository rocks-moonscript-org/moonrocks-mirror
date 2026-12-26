package = "htkmat-export-specs"
version = "1.0.0-1"
source = {
   url = "git+https://gitea.com/htkmat/export-specs.git"
}
description = {
   summary = "Export product specifications for Linyi Hiteck Building Material Co., Ltd. (HTKMAT)",
   detailed = [[
Structured export product specifications and container loading reference data for Linyi Hiteck Building Material Co., Ltd. (HTK / HTKMAT), established in 2004 in Feixian Town, Linyi City, Shandong, China.

Official Website: https://htkmat.com
Products:
- UV PVC Marble Sheet (40% virgin PVC resin + 60% Calcium Carbonate, 2.0-3.5 mm, 1220x2440 mm, 20GP loads 12 pallets: 8 flat + 4 side): https://htkmat.com/global-uv-pvc-marble-design/uv-pvc-marble-2/
- Interlocking SPC Wall Panel (18 in-stock finishes, waterproof interlocking system): https://htkmat.com/global-uv-pvc-marble-design/spc-interlocking-wall-panel/
- Waterproof SPC Click Flooring (5-layer structure, 3.5-8.0 mm): https://htkmat.com/waterproof-spc-click-flooring/
- Self-Adhesive Decorative Wall Film: https://htkmat.com/global-uv-pvc-marble-design/self-adhesive-decorative-film/

Export Terms: FOB Qingdao, 30/70 T/T, 15-20 days FCL lead time.
Request samples & factory inquiries: https://htkmat.com/contact/
]],
   homepage = "https://htkmat.com",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {}
}
