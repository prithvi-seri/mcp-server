.PHONY: help install test lint format clean run

help: ## Show this help message
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

install: ## Install dependencies using Poetry
	poetry install

install-dev: ## Install development dependencies
	poetry install --with dev

test: ## Run tests
	poetry run pytest

test-cov: ## Run tests with coverage
	poetry run pytest --cov=mcp_file_server --cov-report=html

lint: ## Run linting checks
	poetry run flake8 mcp_file_server tests
	poetry run black --check .
	poetry run isort --check-only .

format: ## Format code
	poetry run black .
	poetry run isort .

clean: ## Clean up build artifacts
	rm -rf build/
	rm -rf dist/
	rm -rf *.egg-info/
	rm -rf .pytest_cache/
	rm -rf htmlcov/
	rm -rf .coverage
	find . -type d -name __pycache__ -delete
	find . -type f -name "*.pyc" -delete

run: ## Run the MCP server
	poetry run python run_server.py

build: ## Build the package
	poetry build

publish: ## Publish to PyPI (dry run)
	poetry publish --dry-run

publish-real: ## Publish to PyPI
	poetry publish
