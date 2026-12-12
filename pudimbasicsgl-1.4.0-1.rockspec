rockspec_format = "3.0"

package = "PudimBasicsGl"
version = "1.4.0-1"

source = {
    url = "https://github.com/pessoa736/PudimBasicsOpenGL/archive/refs/tags/v1.4.0-1.tar.gz",
    tag = "v1.4.0-1",
    dir = "PudimBasicsOpenGL-1.4.0-1"
}

description = {
    summary = "PudimBasicsGl - Pudim Basics OpenGL",
    detailed = [[
        A minimal 2D graphics library for Lua using OpenGL.

        Changes in 1.4.0:
        ### Added

        - **`pb.math` vectors and matrices of any size.** One constructor,
          `pb.math.vec(...)`, makes vectors of N components (a Lua list with a
          metatable; `v.x`/`v.y`/`v.z`/`v.w` read and write components 1-4), and
          `pb.math.mat(rows, cols, ...)` makes matrices of rows x cols stored as **one
          flat list** in row-major order, with `rows` and `cols` fields. The `+ - * /`
          operators and `pb.math.add/sub/mul/div` work between matrices, vectors and
          numbers (matrix product, matrix x vector, vector x matrix, scaling, element
          by element). New: `identity`, `dot`, `cross` (3D, or 2D as a number),
          `length`, `normalize`, `distance`, `transpose`, `determinant`, `inverse`, and
          `lerp` on vectors and matrices; methods on the objects (`v:length()`,
          `m:get(i, j)`, `m:inverse()`...) and `tostring` (`Vec(1, 2)`, `Mat2x2(1, 2; 3, 4)`).
          `shader:set_mat4` expects column-major order: pass `m:transpose()`.
        - The API generator writes `---@operator` annotations for classes
          (`operators` in `api/*.lua`), so LuaLS types `v + w`, `A * v`, etc.

        ### Deprecated

        - `pb.math.vec2`, `vec3`, `vec4`, `vec_add`, `vec_sub`, `vec_scale`,
          `vec_length`, `vec_normalize`, `vec_dot` are now thin wrappers over the new
          functions and will be removed in 2.0. Migration: `vec2(x, y)` → `vec(x, y)`,
          `vec_add(a, b)` → `a + b`, `vec_scale(v, s)` → `v * s`,
          `vec_length/normalize/dot` → `length/normalize/dot`.

        ### Changed

        - The vectors returned by `vec2/vec3/vec4` and the old `vec_*` functions are
          now `Vec` objects: `v.x`, `v.y`... work as before, but the components are
          stored as a list (`v[1]`, `v[2]`), so `pairs(v)` no longer yields `"x"`, `"y"`.
          `vec_add`, `vec_sub` and `vec_scale` now use every component (before, `w` was
          dropped) and raise an error when the sizes differ.
    ]],
    homepage = "https://github.com/pessoa736/PudimBasicsOpenGL",
    license = "MIT",
    maintainer = "pessoa736 <pessoa736@github.com>"
}

dependencies = {
    "lua >= 5.4"
}

-- OpenGL itself is loaded at runtime by glad, so only GLFW is required at
-- build time.
external_dependencies = {
    GLFW = {
        header = "GLFW/glfw3.h",
        library = "glfw"
    },
    platforms = {
        windows = {
            GLFW = {
                header = "GLFW/glfw3.h",
                library = "glfw3"
            },
        }
    }
}

build = {
    type = "builtin",
    modules = {
        PudimBasicsGl = {
            sources = {
                "src/main.c",
                "src/platform/window.c",
                "src/platform/input.c",
                "src/render/renderer.c",
                "src/render/texture.c",
                "src/render/text.c",
                "src/render/camera.c",
                "src/render/shader.c",
                "src/render/ui.c",
                "src/render/gl_context.c",
                "src/util/log.c",
                "src/util/fs.c",
                "src/audio/audio.c",
                "src/core/lua_window.c",
                "src/core/lua_renderer.c",
                "src/core/lua_time.c",
                "src/core/lua_texture.c",
                "src/core/lua_input.c",
                "src/core/lua_audio.c",
                "src/core/lua_text.c",
                "src/core/lua_camera.c",
                "src/core/lua_shader.c",
                "src/core/lua_math.c",
                "src/core/lua_studio.c",
                "src/core/lua_ui.c",
                "external/glad/src/glad.c",
            },
            incdirs = {
                "external/glad/include",
                "external",
                "src",
                "$(GLFW_INCDIR)",
            },
            libdirs = {
                "$(GLFW_LIBDIR)",
            },
            libraries = { "glfw", "GL", "m", "dl", "pthread" },
        }
    },
    copy_directories = { "examples", "library", "docs", "luals-addon" },
    install = {
        bin = {
            ["pbgl"] = "bin/pbgl"
        }
    },
    platforms = {
        windows = {
            modules = {
                PudimBasicsGl = {
                    libraries = { "glfw3", "opengl32", "gdi32", "m" },
                }
            }
        },
        macosx = {
            modules = {
                PudimBasicsGl = {
                    libraries = { "glfw", "m" },
                }
            }
        }
    }
}
