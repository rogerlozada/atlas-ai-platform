.PHONY: install lint

install:
	./scripts/install.sh

lint:
	uv run --locked ruff check .
	uv run --locked ruff format --check .
