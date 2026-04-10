# quant-research-engine

Multi-market algorithmic research engine for US equities, India (Nifty 50), Europe (DAX), and Japan (Nikkei 225).

Built with institutional-grade methodology: Murphy technical signals, Fama-French factor decomposition, Almgren-Chriss execution cost modelling, fractional Kelly position sizing, and walk-forward validation.

---

## What this is

A research framework for understanding how global equity markets connect and how to build systematic trading signals that survive realistic cost and validation assumptions. Not a get-rich-quick script — a proper research engine built module by module.

## Architecture

```
quant-research-engine/
├── data/          # Sprint 1 — universe, fetcher, cleaner, loader
├── signals/       # Sprint 2 — Murphy technicals (RSI, MACD, S/R, patterns)
├── global_sync/   # Sprint 3 — cross-market spillover, DXY, correlations
├── factors/       # Sprint 4 — Fama-French 5-factor decomposition
├── execution/     # Sprint 5 — spread model, Almgren-Chriss impact, Kelly sizing
├── backtest/      # Sprint 6 — walk-forward engine, tearsheet, attribution
├── tests/         # pytest suite, one file per module
├── notebooks/     # research notebooks
└── scripts/       # CLI entry points
```

## Stack

| Layer      | Technology                    | Why                                  |
| ---------- | ----------------------------- | ------------------------------------ |
| DataFrames | Polars                        | Rust-backed, 10× faster than pandas |
| Numerics   | NumPy + SciPy                 | SIMD-vectorised on Apple Silicon     |
| JIT loops  | Numba                         | Near-Rust speed for event loops      |
| Data       | yfinance + exchange-calendars | Free, reliable, 4 markets            |
| Testing    | pytest                        | Standard, simple                     |
| Linting    | Ruff                          | Rust-backed, fast                    |

## Setup

```bash
# 1. Clone
git clone git@github.com:YOUR_USERNAME/quant-research-engine.git
cd quant-research-engine

# 2. Create virtual environment
python3.12 -m venv .venv
source .venv/bin/activate

# 3. Install
make install-dev

# 4. Copy env template
cp .env.example .env

# 5. Fetch data (after Sprint 1 is complete)
make fetch

# 6. Run tests
make test
```

## Progress

| Sprint | Module                                         | Status         |
| ------ | ---------------------------------------------- | -------------- |
| 1      | `data/`— universe, fetcher, cleaner, loader | 🔄 in progress |
| 2      | `signals/`— Murphy technicals               | ⏳ planned     |
| 3      | `global_sync/`— cross-market correlations   | ⏳ planned     |
| 4      | `factors/`— Fama-French decomposition       | ⏳ planned     |
| 5      | `execution/`— cost model + Kelly sizing     | ⏳ planned     |
| 6      | `backtest/`— walk-forward + tearsheet       | ⏳ planned     |

## Markets covered

* **US** — S&P 500 (NYSE/NASDAQ), daily bars, USD
* **India** — Nifty 50 (NSE), daily bars, INR
* **Europe** — DAX 40 (XETRA), daily bars, EUR
* **Japan** — Nikkei 225 (TSE), daily bars, JPY

## Methodology

**Signal generation** follows John Murphy's *Technical Analysis of the Financial Markets* — S/R zone clustering (DBSCAN), Rule-of-Three trendlines (linear regression), volume confirmation (OBV + 20d average), and classical chart patterns as extrema sequences.

**Factor decomposition** uses the Fama-French 5-factor model to isolate idiosyncratic alpha from factor beta exposure. Signals are only acted on when the move is stock-specific, not explained by market, size, value, profitability, or investment factors.

**Execution costs** are modelled explicitly using Almgren-Chriss linear market impact plus bid-ask spread estimates from average daily volume. Every backtest PnL is net of realistic transaction costs.

**Position sizing** uses fractional Kelly (0.5× Kelly) scaled by ATR-normalised volatility, with hard caps on single-stock (5%) and sector (25%) concentration.

**Validation** uses walk-forward optimisation with 3-year training windows and 6-month out-of-sample test windows. No parameters are ever fit on test data.

## Disclaimer

This project is for research and educational purposes. Nothing here constitutes financial advice. Always do your own due diligence before deploying capital.

---

Built with Python 3.12 · Polars · NumPy · yfinance
