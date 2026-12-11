package = "stencil-print-calibration"
version = "0.1.0-1"
source = {
    url = "git+https://github.com/airobushotpot/stencil-print-calibration.git",
    tag = "v0.1.0",
    dir = "stencil-print-calibration",
}
description = {
    summary = "Calculate a corrected stencil print size from a measured calibration ruler.",
    homepage = "https://tattoostencilmaker.art/tattoo-stencil-printing",
    license = "MIT",
}
dependencies = { "lua >= 5.1" }
build = {
    type = "builtin",
    modules = { stencil_print_calibration = "stencil_print_calibration.lua" },
    copy_directories = {},
}
