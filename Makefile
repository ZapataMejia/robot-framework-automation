.PHONY: install install-browsers test test-web test-api test-data-driven test-smoke test-parallel report allure clean lint format help

help:
	@echo "Robot Framework Automation — available commands:"
	@echo ""
	@echo "  make install           Install Python deps + Robot Framework libraries"
	@echo "  make install-browsers  Install Playwright browsers for Browser Library"
	@echo "  make test              Run the full suite (all tests)"
	@echo "  make test-web          Run only web UI tests (Browser Library)"
	@echo "  make test-api          Run only API tests (RequestsLibrary)"
	@echo "  make test-data-driven  Run data-driven tests"
	@echo "  make test-smoke        Run only tests tagged 'smoke'"
	@echo "  make test-parallel     Run suite in parallel with pabot (4 processes)"
	@echo "  make allure            Generate and serve Allure report"
	@echo "  make lint              Lint Python libraries with ruff"
	@echo "  make format            Format Python libraries with ruff"
	@echo "  make clean             Remove reports, logs, caches"

install:
	pip install -r requirements.txt
	rfbrowser init

install-browsers:
	rfbrowser init

test:
	robot --outputdir results tests/

test-web:
	robot --outputdir results --include web tests/web/

test-api:
	robot --outputdir results --include api tests/api/

test-data-driven:
	robot --outputdir results --include data_driven tests/data_driven/

test-smoke:
	robot --outputdir results --include smoke tests/

test-parallel:
	pabot --processes 4 --outputdir results tests/

report:
	@echo "Reports available at results/report.html and results/log.html"

allure:
	robot --listener allure_robotframework --outputdir results tests/
	allure serve results/allure

lint:
	ruff check libraries/

format:
	ruff format libraries/

clean:
	rm -rf results/ allure-results/ allure-report/ .pytest_cache/ __pycache__/
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete 2>/dev/null || true
