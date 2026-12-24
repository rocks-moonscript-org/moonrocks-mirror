local git_ref = '1.27.12'
local modrev = git_ref
local specrev = '1'

local repo_url = 'https://gitlab.lisn.upsaclay.fr/texlive/luatex'

rockspec_format = '3.0'
package = 'luahbtex'
version = modrev .. '-' .. specrev

description = {
  summary = 'an extended version of pdfTeX using Lua as an embedded scripting language',
  detailed =
  [[The LuaTeX project's main objective is to provide an open and configurable variant of TeX while at the same time offering downward compatibility]],
  labels = { 'Engine' },
  homepage = 'https://www.luatex.org/',
  license = "GPL-2.0"
}

source = {
  url = repo_url .. '/-/archive/' .. git_ref .. '/luatex-' .. git_ref .. '.zip',
  dir = 'luatex-' .. git_ref,
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = repo_url:gsub('https', 'git+https')
  }
end

build = {
  type = 'command',
  patches = {
    -- https://github.com/termux/termux-packages/blob/748c1b7b6880b576b095830d0bdfb9790f107141/packages/texlive-bin/libandroid-complex-math.patch
    ['fix-android.diff'] = [[
--- old/source/texk/web2c/luatexdir/luaffi/dynasm/dasm_proto.h
+++ new/source/texk/web2c/luatexdir/luaffi/dynasm/dasm_proto.h
@@ -10,6 +10,10 @@
 #include <stddef.h>
 #include <stdarg.h>

+#if defined __ANDROID__ && __ANDROID_API__ < 26
+double complex cpow(double complex, double complex);
+#endif
+
 #define DASM_IDENT	"DynASM 1.5.0"
 #define DASM_VERSION	10500	/* 1.5.0 */

]],
  },
  build_command = [[CFLAGS=-std=gnu99 ./build.sh --nolua53 --luahb --parallel]],
  install = {
    bin = {
      luahbtex = 'build/texk/web2c/luahbtex'
    },
    conf = {
      ['../web2c/texmf.cnf'] = 'source/texk/kpathsea/texmf.cnf'
    },
    -- https://github.com/luarocks/luarocks/issues/1817
    lib = {
      ['luahbtex.so'] = 'source/texk/kpathsea/texmf.cnf'
    },
  }
}
