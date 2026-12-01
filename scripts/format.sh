#!/bin/zsh
set -e
ruff check --fix . && ruff format .
yamlfmt -w .
taplo format
rumdl --fix .
echo "format complete"
