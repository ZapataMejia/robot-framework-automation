# Robot Framework Automation

![Robot Framework](https://img.shields.io/badge/Robot%20Framework-7.0%2B-000000?logo=robotframework&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.11%20%7C%203.12-3776AB?logo=python&logoColor=white)
![Browser Library](https://img.shields.io/badge/Browser%20Library-Playwright-2EAD33?logo=playwright&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-ready-2496ED?logo=docker&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-yellow)

A production-grade Robot Framework project covering **web UI**, **REST API** and **data-driven** testing with modern tooling: `Browser Library` (Playwright-based), `RequestsLibrary`, `DataDriver`, custom Python keywords, parallel execution with `pabot` and full CI/CD via GitHub Actions.

Built to demonstrate how Robot Framework fits into a modern QA stack — keyword-driven readability on top of the same engines that power Playwright and pytest.

---

## Why Robot Framework?

Most modern QA teams reach for Playwright, Cypress or pytest. Robot Framework is still the right choice when:

- **Manual QAs are transitioning to automation** — keyword-driven syntax reads almost like English.
- **Cross-functional stakeholders review tests** — product, compliance and support teams can read `.robot` files directly.
- **You need a single tool for web + API + mobile + custom protocols** — the ecosystem has 150+ libraries.
- **Acceptance tests should double as living documentation** — each test is a spec a human can audit.

This project shows Robot Framework carrying its weight in a 2026 stack: powered by Playwright under the hood, wired into GitHub Actions, containerised with Docker, and extended with real Python code when keywords aren't enough.

---

## Architecture

```
robot-framework-automation/
├── resources/
│   ├── common/
│   │   ├── config.resource            # Environment variables + global defaults
│   │   └── hooks.resource             # Suite setup/teardown (browser lifecycle)
│   ├── web/                           # Page Object-style keyword files
│   │   ├── LoginPage.resource         # Authentication actions + assertions
│   │   ├── InventoryPage.resource     # Catalog + cart interactions
│   │   └── CheckoutPage.resource      # Shipping form + order confirmation
│   └── api/
│       └── api_client.resource        # RequestsLibrary wrapper (GET/POST/PUT/DELETE)
├── libraries/
│   └── DataGeneratorLib.py            # Custom Python keywords (Faker-backed)
├── tests/
│   ├── web/                           # Browser Library suites (4 + 5 + 2 tests)
│   │   ├── login.robot
│   │   ├── shopping.robot
│   │   └── checkout.robot
│   ├── api/                           # RequestsLibrary suites (5 + 4 tests)
│   │   ├── users_crud.robot
│   │   └── posts.robot
│   └── data_driven/                   # DataDriver template suites
│       └── login_variants.robot       # 7 login scenarios from one CSV row set
├── data/
│   └── login_credentials.csv          # Test data for the data-driven suite
├── .github/workflows/
│   └── ci.yml                         # Matrix: Python 3.11/3.12 × 3 browsers + lint
├── Dockerfile                         # Reproducible containerised execution
├── Makefile                           # Convenience commands
├── robot.toml                         # Project-level Robot Framework config
├── requirements.txt
└── .env.example
```

---

## What this project demonstrates

| Capability | Where to find it |
|---|---|
| Browser Library (Playwright) across 3 engines | `tests/web/`, CI matrix in `ci.yml` |
| RESTful API testing with contract + performance assertions | `tests/api/`, `resources/api/api_client.resource` |
| Page Object pattern adapted to Robot resource files | `resources/web/*.resource` |
| Custom Python keywords exposed to Robot | `libraries/DataGeneratorLib.py` |
| Data-driven testing (one template, N rows from CSV) | `tests/data_driven/login_variants.robot` |
| Parallel execution with pabot | `make test-parallel` |
| Allure reporting integration | `make allure` |
| Tagging strategy (`smoke`, `regression`, `e2e`, `performance`, `negative`) | `Force Tags` headers in every suite |
| Environment-driven config (no hardcoded secrets) | `.env.example` + `config.resource` |
| Containerised execution with Playwright browsers baked in | `Dockerfile` |
| CI with artifact upload per job | `.github/workflows/ci.yml` |

---

## Quick start

### Prerequisites

- Python 3.11 or 3.12
- Node.js 20+ (Browser Library installs Playwright browsers under the hood)
- Make (optional but recommended)

### Install

```bash
git clone https://github.com/ZapataMejia/robot-framework-automation.git
cd robot-framework-automation

python -m venv .venv && source .venv/bin/activate
make install          # installs Python deps AND runs `rfbrowser init`

cp .env.example .env  # tweak if needed — defaults already point to public demo apps
```

### Run the suites

```bash
make test             # full suite (web + api + data-driven)
make test-api         # only API tests (no browser needed — fast, CI-friendly)
make test-web         # only web UI tests
make test-data-driven # only the DataDriver-powered login suite
make test-smoke       # just the smoke subset across the whole project
make test-parallel    # run in parallel (4 processes) via pabot
```

Reports land in `results/` — open `results/report.html` and `results/log.html` in a browser.

### Docker

```bash
docker build -t robot-framework-automation .
docker run --rm -v "$PWD/results:/app/results" robot-framework-automation
```

---

## Application under test

| Layer | Target | Why |
|---|---|---|
| Web UI | [saucedemo.com](https://www.saucedemo.com) | Public, stable, purpose-built for automation demos — real auth flow, multiple user personas, full checkout. |
| REST API | [jsonplaceholder.typicode.com](https://jsonplaceholder.typicode.com) | Public fake API that honours REST semantics for full CRUD without auth friction. |

Both targets are free, public and designed to be safely automated — no mocking required to run the suite end-to-end on any machine.

---

## Tagging strategy

Tests are tagged so CI, scheduled jobs and local runs can cherry-pick slices of the suite:

| Tag | Purpose | Typical use |
|---|---|---|
| `smoke` | 30-second sanity check across the whole app | Run on every PR |
| `regression` | Broader coverage, slower | Nightly run |
| `e2e` | Multi-page user journeys | Pre-release |
| `performance` | Response-time budgets | Dedicated perf job |
| `schema` | JSON contract validation | Alongside API smoke |
| `negative` | Failure paths and edge cases | Regression |
| `data_driven` | Template-based tests | On data changes |

Invoke any subset with `robot --include <tag>` or `--include <tagA>AND<tagB>`.

---

## Reporting

Three reporting layers are available out of the box:

1. **Robot Framework native** — `results/report.html` + `results/log.html` (produced by every run).
2. **Allure** — `make allure` launches the Allure server with trends, categories and history.
3. **CI artifacts** — every GitHub Actions job uploads its `results/` folder so failures can be reproduced locally.

---

## Extending the framework

- **New page object** → add a `.resource` file under `resources/web/`, list selectors in `*** Variables ***`, expose business actions in `*** Keywords ***`.
- **New custom keyword in Python** → add a method to `libraries/DataGeneratorLib.py` (or a new library) with the `@keyword` decorator.
- **New data-driven suite** → drop a CSV in `data/`, import it via `Library DataDriver …` in a template test.
- **New environment** → add variables to `.env` and reference them from `resources/common/config.resource` using `%{VAR=default}`.

---

## Why this repository exists

Part of a broader QA portfolio demonstrating end-to-end quality engineering:

- [`playwright-automation-framework`](https://github.com/ZapataMejia/playwright-automation-framework) — TypeScript + Playwright, POM, CI/CD
- [`cypress-e2e-boilerplate`](https://github.com/ZapataMejia/cypress-e2e-boilerplate) — Cypress starter with custom commands
- [`api-testing-framework`](https://github.com/ZapataMejia/api-testing-framework) — Python + pytest + Pydantic for APIs
- [`visual-regression-testing`](https://github.com/ZapataMejia/visual-regression-testing) — Playwright-based visual regression
- [`k6-performance-testing`](https://github.com/ZapataMejia/k6-performance-testing) — Load and performance testing

Each repo demonstrates a specific discipline; together they cover the quality strategy I build for early-stage and high-growth teams.

---

## License

MIT — see [LICENSE](LICENSE).

## Author

**Santiago Zapata Mejía** — QA Engineering & Test Automation Strategist
[GitHub](https://github.com/ZapataMejia) · [LinkedIn](https://linkedin.com/in/zapatamejia) · szapatamejia193@gmail.com
