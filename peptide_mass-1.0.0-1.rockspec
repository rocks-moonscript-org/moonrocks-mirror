rockspec_format = "3.0"
package = "peptide_mass"
version = "1.0.0-1"
source = {
   url = "https://archive.org/download/peptide-mass-lua/peptide_mass-1.0.0.tar.gz",
   md5 = "8c1a910b9d784a5e9e42c807c8f4073b"
}
description = {
   summary = "Formula, molecular weight and m/z of a peptide from its sequence",
   detailed = [[
Works out the formula, average mass, monoisotopic mass and m/z of a linear
peptide from its one-letter sequence. Handles an acetylated N-terminus, an
amidated C-terminus and disulfide bonds. No dependencies.

Made with AI assistance by the team behind Peptide Assistant.
]],
   homepage = "https://peptideassistant.com",
   license = "MIT",
   labels = { "chemistry", "science" }
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      peptide_mass = "peptide_mass.lua"
   }
}
test = {
   type = "command",
   script = "test/test.lua"
}
