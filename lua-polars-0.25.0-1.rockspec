package = "lua-polars"
version = "0.25.0-1"

source = {
   url = "git+https://github.com/numeric-lua/lua-polars.git",
   tag = "v0.25.0",
}

description = {
   summary = "LuaJIT DataFrame bindings over Rust Polars",
   detailed = [[
Eager DataFrames over Polars: CSV/Parquet/JSON readers and writers with CSV
delimiter/header/quote/comment/columns/renames/dtypes/null-values reader
options, per-column null markers, skip-rows/row-limit windows, post-header row
skipping, CSV/JSON schema-inference length, decimal-comma numbers, date
inference, UTF-8 lossy decoding, truncation of ragged rows, recovery of
unparsable values, empty-file handling, low-memory reads, and post-read
rechunking; Parquet column projections, row windows, low-memory and rechunk
read modes, footer/row-group/column-chunk/page metadata inspection; Parquet
compression/statistics/chunk-size/metadata/parallelism writer options; CSV
delimiter/header/null-value/line-terminator/quote-style/float-precision/BOM/
decimal-comma writer options; JSON array/JSON Lines formats with projections,
pretty arrays, lenient JSON Lines parsing, and JSON Lines string output;
SQL, select, filter, sort with null placement, sortedness checks, top/bottom k,
group-by and grouped aggregates, value counts, joins, row-wise concat/hstack,
head/tail/slice, indexed row take, row editing, row sampling/partitioning,
column and row value access, row reversal, transpose, shifting, differences,
cumulative operations, clipping, row striding, null masks, forward/backward and
aggregate null filling, duplicate/unique markers, dtype selection and casts,
column reordering/renaming/selection/cleaning, schema and profiling helpers,
strict column casting, subset distinct rows, list-column explode, struct
unnest, string/numeric/temporal transforms, predicate and row filters,
horizontal aggregates, column-scoped null dropping and filling, NaN filling
and dropping, size/chunk estimates, ordered columns, and JSON/CSV/table
conversion. Requires LuaJIT and a Rust toolchain at build time.
]],
   homepage = "https://github.com/numeric-lua/lua-polars",
   license = "BSD-3-Clause",
}

dependencies = {
   "lua >= 5.1",
}

build = {
   type = "command",
   build_command = "sh scripts/ensure-bridge.sh",
   install_command = "sh scripts/install-rock.sh \"$(LUADIR)\" \"$(LIBDIR)\"",
}
