# Risk Pulse: team context and rules

## Who we are
Data analysts in Credit Risk (PD models, IFRS 9 macro overlays), Fraud (transaction and first-party fraud monitoring) and Customer Analytics (savings, spending and churn behaviour). We work in Python.

## Data rules (non-negotiable)
- Macro data comes only from FRED, via the FRED MCP or the FRED API, and only for series published by official agencies.
- Before using any FRED series, read its notes. If the notes contain a third-party copyright, do not use the series and say why.
- Never write FRED data to disk or commit it to git. Fetch it at runtime.
- Every page shows per-series citations and this notice: "This product uses the FRED® API but is not endorsed or certified by the Federal Reserve Bank of St. Louis."
- Never use real customer data. Synthetic data only.
- Never read .env or print secrets. Code reads keys from environment variables.

## Engineering standards
- Python 3.10+, Streamlit, pandas, plotly. Keep app.py under 250 lines.
- Colorblind-safe palette. Units in every chart title.
- Parameterised SQL only. No pickle, no eval.

## Git
- Work on feature branches. Never push to main. Never merge.
- Every PR description includes: data lineage, excluded series, security review results, how to run.
