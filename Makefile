# ─────────────────────────────────────────────────────────────
# quant-research-engine  |  Makefile
# Usage: make <target>
# ─────────────────────────────────────────────────────────────

.PHONY: install install-dev fetch test lint format typecheck clean help

# ── Setup ─────────────────────────────────────────────────────

install:
	uv pip install -e .

install-dev:
	uv pip install -e ".[dev]"
	@echo "✓ Dev dependencies installed"

# ── Data ──────────────────────────────────────────────────────

fetch:
	python scripts/fetch_data.py
	@echo "✓ Market data fetched and cached"

fetch-us:
	python scripts/fetch_data.py --market us

fetch-india:
	python scripts/fetch_data.py --market india

fetch-all:
	python scripts/fetch_data.py --market all

# ── Research ──────────────────────────────────────────────────

signals:
	python scripts/run_signals.py

backtest:
	python scripts/run_backtest.py
	@echo "✓ Backtest complete — see notebooks/03_backtest_tearsheet.ipynb"

# ── Quality ───────────────────────────────────────────────────

test:
	pytest tests/ -v --tb=short

test-cov:
	pytest tests/ --cov=. --cov-report=term-missing --cov-report=html

lint:
	ruff check .

format:
	ruff format .

typecheck:
	mypy . --ignore-missing-imports

check: lint typecheck test
	@echo "✓ All checks passed"

# ── Git shortcuts ─────────────────────────────────────────────

push:
	git add -A
	git status
	@read -p "Commit message: " msg; git commit -m "$$msg"
	git push origin main
	@echo "✓ Pushed to GitHub"

# ── Cleanup ───────────────────────────────────────────────────

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null; true
	find . -type d -name ".pytest_cache" -exec rm -rf {} + 2>/dev/null; true
	find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null; true
	find . -name "*.pyc" -delete 2>/dev/null; true
	@echo "✓ Cleaned"

# ── Help ──────────────────────────────────────────────────────

help:
	@echo ""
	@echo "  quant-research-engine — available commands"
	@echo ""
	@echo "  make install      install dependencies"
	@echo "  make install-dev  install + dev tools (pytest, ruff, mypy)"
	@echo "  make fetch        download all market data"
	@echo "  make test         run test suite"
	@echo "  make lint         check code style"
	@echo "  make format       auto-format code"
	@echo "  make backtest     run full walk-forward backtest"
	@echo "  make push         add, commit, push to GitHub"
	@echo "  make clean        remove cache files"
	@echo ""