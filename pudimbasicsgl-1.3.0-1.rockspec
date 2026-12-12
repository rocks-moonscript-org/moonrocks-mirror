rockspec_format = "3.0"

package = "PudimBasicsGl"
version = "1.3.0-1"

source = {
    url = "https://github.com/pessoa736/PudimBasicsOpenGL/archive/refs/tags/v1.3.0-1.tar.gz",
    tag = "v1.3.0-1",
    dir = "PudimBasicsOpenGL-1.3.0-1"
}

description = {
    summary = "PudimBasicsGl - Pudim Basics OpenGL",
    detailed = [[
        A minimal 2D graphics library for Lua using OpenGL.

        Changes in 1.3.0:
        ### Added

        - **`pb.run{ load, update, draw, draw_ui, ... }`**: an optional main loop with
          callbacks, written in Lua over the regular API and embedded in the module
          (`src/lua/run.lua`). Options for the window (`title`, `width`, `height`,
          `resizable`, `vsync`, `fullscreen`, `clear_color`), a fixed time step
          (`fixed_dt`), a cap on long frames (`max_dt`) and `resize` / `focus` /
          `quit` callbacks. Unknown fields raise an error; errors in callbacks close
          the window and propagate with a traceback. See `examples/run_demo.lua`.
        - **LuaLS addon** (`luals-addon/PudimBasicsGl`): enable it with
          `Lua.workspace.userThirdParty` and the editor offers it in every project that
          requires the module. The hover shows what is inside each object: one
          documented entry per method of `Texture`, `Window`, `Sound`, `SoundGroup`,
          `Font`, `Shader` and `Watcher`, the fields of `Color`, `RendererInfo`
          (`renderer.get_info()`), `RunConfig` and `UiTheme`, and the value of every
          constant (`KEY_*`, `GAMEPAD_*`, `MOUSE_*`, `math.PI`, `renderer.colors.*`).
        - `tostring()` of every object shows its state: `Texture(64x64, target)`,
          `Window(800x600 "title", current)`, `Font(24px, line height 28)`,
          `Sound(42.01s, playing, looping, volume 0.5)`, `SoundGroup(volume 0.4, 2 sounds)`,
          `Shader(program 3, from files)`, `Watcher(2 paths, 14 files)`, or
          `...(destroyed)`.
        - `docs/api.md`: full API reference (parameters, return values, examples).
        - `docs/2.0-evaluation.md` (Portuguese): the breaking changes considered for 2.0
          and what was decided.

        ### Changed

        - **The API is described once, in `api/*.lua`**, and `scripts/gen_api.lua`
          (`make docs`) generates the LuaLS annotations, `docs/api.md` and the API
          tables of both READMEs from it. `tests/test_api.lua` compares the description
          with the compiled module in both directions (functions, methods read from the
          metatables, constant values) and fails when a generated file is out of date
          or a doc/example uses a `pb.*` function that does not exist.
        - Annotation types are namespaced: `PudimBasicsGl.Window`, `PudimBasicsGl.Texture`,
          `PudimBasicsGl.Color`... so they do not clash with the user's classes. The
          short names (`Window`, `Texture`...) remain as aliases.
        - `pbgl new` points `.luarc.json` at the addon's annotations.
        - The LuaRocks package also installs `luals-addon/`.

        ### Fixed

        - Build on macOS (`src/util/fs.c` used `st_mtimespec`, hidden in strict POSIX mode).
        - Windows build instructions and CI use MSYS2 UCRT64 (MSYS2 dropped the MINGW64
          GLFW package); the makefile takes the Lua paths from `MINGW_PREFIX`.
        - Intermittent crash (about 1 run in 20) when a program that used audio
          exited: the audio engine kept its mixing thread running while Lua unloaded
          the module. The engine now stops when the Lua state closes.
        - Documentation that had drifted from the code: `load_with_colorkey` takes
          `r, g, b` (not a hex color); `time.sleep` really sleeps (it was still
          described as a busy-wait); `renderer.get_info()` and `ui.get_theme()` return
          typed tables; `pb.math.PI` / `TAU` / `HALF_PI` were missing from the
          annotations; the Portuguese README had no `pb.math` section and claimed the
          annotations load by themselves; the README referred to `PudimBasicsGl.Window`
          / `PudimBasicsGl.Texture` types that did not exist.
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
