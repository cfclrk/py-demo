PROJECT_DIR = src
PYPI_URL ?= https://upload.pypi.org/legacy/
PYTHON_VERSION := $(shell cat .python-version)

# Platforms to build native executables for. Use SCIE_PLATFORMS=current to build only
# for this machine, which produces dist/py-demo instead of dist/py-demo-<platform>.
SCIE_PLATFORMS ?= linux-x86_64 linux-aarch64 macos-x86_64 macos-aarch64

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
# Build self-contained executables (scies) that embed a Python interpreter. Since this
# project is pure Python, executables for every platform can be built on any machine.
binary:
	uv build --wheel --clear --out-dir build/wheel
	rm -f dist/py-demo dist/py-demo-*
	uv run pex build/wheel/*.whl \
	  --console-script py-demo \
	  --venv \
	  --scie eager \
	  --scie-only \
	  --scie-pbs-stripped \
	  --scie-python-version ${PYTHON_VERSION} \
	  $(addprefix --scie-platform ,${SCIE_PLATFORMS}) \
	  --output-file dist/py-demo

.PHONY: clean
clean:
	rm -rf build dist .mypy_cache .pytest_cache .ruff_cache
	find . -path ./.venv -prune -o -name __pycache__ -type d -prune -exec rm -r {} +
