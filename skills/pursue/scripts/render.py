# /// script
# requires-python = ">=3.11"
# dependencies = ["typst==0.15.2"]
# ///
"""Render a resume or letter: render.py resume.yaml writes resume.pdf beside it,
and reports its length and any entry lacking what its neighbours have."""

import json
import sys
from pathlib import Path

import typst

source = Path(sys.argv[-1]).resolve()
if source.suffix != ".yaml" or not source.exists():
    sys.exit(__doc__)
target = source.with_suffix(".pdf")
target.unlink(missing_ok=True)  # a failed render must not leave an old page looking current
try:
    page = typst.Compiler(Path(__file__).with_name("page.typ"), root="/", ignore_system_fonts=True, sys_inputs={"data": str(source)})
    page.compile(output=target)
    notes = json.loads(page.query("<note>", field="value"))
except typst.TypstError as error:
    sys.exit(f"{source.name} did not render: {error}")

unprintable = {c for c in source.read_text(encoding="utf-8") if "\u0590" <= c <= "\u1dff" or c > "\u2e7f"}
if unprintable:
    notes.append(f"may print blank, check the page: {' '.join(sorted(unprintable))}")
print(target, *notes, sep="\n  ")
