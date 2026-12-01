#!/bin/zsh
set -e
ruff check .
rumdl .
yamlfmt .
echo "lint complete"
