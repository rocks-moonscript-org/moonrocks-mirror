local git_ref = 'CJK-4-8-5'
local modrev = '4.8.5'
local specrev = '1'

local repo_url = 'https://git.savannah.gnu.org/git/cjk.git'

rockspec_format = '3.0'
package = 'cjk'
version = modrev .. '-' .. specrev

description = {
  summary = 'Support for Chinese, Japanese, and Korean in LaTeX',
  detailed =
  [[CJK is a macro package for LaTeX, providing simultaneous support for Chinese, Japanese, Korean, and Thai in many encodings, including Unicode.]],
  labels = { 'Chinese', 'Japanese', 'Korean', 'Thai' },
  homepage = 'https://ctan.org/pkg/cjk',
  license = 'GPL-2.0'
}

dependencies = { 'latex-base', 'latex-graphics', 'ulem' }

source = {
  url = repo_url:gsub('https', 'git+https'),
  tag = git_ref,
}

if modrev == 'scm' or modrev == 'dev' then
  source = {
    url = 'https://mirrors.ctan.org/language/chinese/CJK/cjk-4.8.5.tar.gz',
    dir = 'cjk-4.8.5',
  }
end

build = {
  type = 'command',
  build_command = [[
    mkdir -p tex/latex/cjk doc/latex/cjk
    cp -r texinput/. tex/latex/cjk/
    find doc -mindepth 1 -maxdepth 1 ! -name latex -exec cp -r {} doc/latex/cjk/ \;
    find doc -mindepth 1 -maxdepth 1 ! -name latex -exec rm -rf {} \;
  ]],
  copy_directories = { 'tex', 'doc' },
}
