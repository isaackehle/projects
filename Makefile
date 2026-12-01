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

clean:
	rm -rf .venv build dist *.egg-info
