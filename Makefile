TARGET ?= .
OUTPUT ?= graph.html
EXCLUDE ?= venv,__pycache__

.PHONY: install run run-out run-exclude clean test test-cov lint

install:
	@uv sync

run:
	@uv run pydescope $(TARGET)

run-out:
	@uv run pydescope $(TARGET) --output $(OUTPUT)

run-exclude:
	@uv run pydescope $(TARGET) --exclude $(EXCLUDE)

test:
	@uv run pytest

test-cov:
	@uv run pytest --cov=pydescope --cov-report=term-missing

lint:
	@uv run ruff check .

clean:
	# Remove Python bytecode caches
	@powershell -Command "Get-ChildItem -Recurse -Directory -Filter '__pycache__' | Remove-Item -Recurse -Force"
	
	# Remove generated reports
	@powershell -Command "Remove-Item -Force *.html -ErrorAction SilentlyContinue"
	
	# Remove coverage artifacts
	@powershell -Command "Remove-Item -Recurse -Force htmlcov -ErrorAction SilentlyContinue"
	@powershell -Command "Remove-Item -Force .coverage -ErrorAction SilentlyContinue"


