# Analysis

`stats.ipynb` produces the code-composition figures used in the thesis: number
of source files and lines of code per language, as a pair of pie charts saved to
`stats-code-files.png`.

It walks a directory named `staty/` — a copy of the project tree placed next to
the notebook — and buckets files by extension (`.ipynb`, `.kt`, `.cfg`, `.dart`,
`dockerfile`, `.py`, `.sh`, `.md`, `.properties`). Notebook LOC counts code
cells only. `staty/` is not committed; point the `os.walk` call at the
repository root to regenerate.

Requires `matplotlib`.
