PROJECT_DIR = src
PYPI_URL ?= https://upload.pypi.org/legacy/

.PHONY: test
test:
	uv run ruff check .
	uv run ruff format --check .
	uv run mypy "${PROJECT_DIR}" tests
	uv run pytest tests

.PHONY: format
format:
	uv run ruff check --select I --fix .
	uv run ruff format .

.PHONY: dist
dist:
	uv build --clear

# Authentication: in GitHub Actions, uv uses PyPI trusted publishing automatically.
# Locally, set UV_PUBLISH_TOKEN to a PyPI API token.
.PHONY: pypi
pypi: dist
	@echo "Publishing to ${PYPI_URL}"
	uv publish --publish-url ${PYPI_URL} dist/*.whl dist/*.tar.gz

.PHONY: binary
binary:
	uv run --with pyinstaller pyinstaller pyinstaller.spec

.PHONY: clean
clean:
	rm -rf build dist .mypy_cache .pytest_cache .ruff_cache
	find . -path ./.venv -prune -o -name __pycache__ -type d -prune -exec rm -r {} +
