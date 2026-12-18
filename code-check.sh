#!/usr/bin/env bash
set -e

uv run pylint interox
uv run mypy interox
uv run pytest

# The notebook-facing helpers live in examples/, outside the package, but
# stay linted and typechecked (DECISIONS.md, 2026-08-12). The notebooks
# themselves are checked by running them.
uv run pylint --source-roots=examples examples/case_explorer.py examples/case_timeline.py
uv run mypy examples/case_explorer.py examples/case_timeline.py
