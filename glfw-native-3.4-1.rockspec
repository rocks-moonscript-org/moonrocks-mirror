package = "glfw-native"
version = "3.4-1"

source = {
    url = "git+https://github.com/TheMonHub/glfw-native",
    tag = "v3.4"
}
description = {
    homepage = "https://github.com/TheMonHub/glfw-native",
    license = "Unlicense"
}

build = {
    type = "cmake",
    variables = {
        INST_LIBDIR = "$(LIBDIR)",
        INSTALL = "ON"
    }
}
