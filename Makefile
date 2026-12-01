.PHONY: lint format fix sync build clean test install dev check all

lint:
	uv run ruff check .
	uv run rumdl .
	uv run yamlfmt .
	uv run taplo lint

format:
	uv run ruff check --fix . && uv run ruff format .
	uv run yamlfmt -w .
	uv run taplo format

fix: format

sync:
	uv sync --extra dev

build:
	uv build

test:
	uv run pytest

install: sync

dev: sync fix lint

check: lint test

clean:
	rm -rf .venv build dist *.egg-info

all: sync fix lint test build

# Per-package helpers
build-common:
	uv build --package packages/common

lint-langgraph:
	uv run ruff check langgraph-prototype/
