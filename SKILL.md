name: diversifi-data
description: Fetches real-time economic indicators (inflation CPI, GDP), governance scores, stock quotes, and diversification metrics from no-key public APIs for wealth protection analysis and portfolio advice.
metadata: {"openclaw":{"emoji":"📊","category":"finance"}}

# DiversiFi Data

Financial and economic data for portfolio protection and diversification analysis.

## When to Use

Use this skill for financial wellbeing queries:
- Inflation rates and economic calendars
- World Bank governance scores for diversification
- Stock prices for portfolio analysis
- CPI-adjusted wealth protection strategies

## Examples

- "What's the latest US CPI inflation rate?"
- "Fetch governance scores for Kenya and compare to regional average"
- "Get AAPL stock quote and suggest if it's a good inflation hedge"
- "Show World Bank diversification indicators for top 5 African economies"

## Usage

```bash
# Get CPI inflation
scripts/diversifi-data.sh inflation

# Get stock quote
scripts/diversifi-data.sh stock AAPL

# Get governance scores
scripts/diversifi-data.sh governance US
```

## Data Sources

| Indicator | Source | Endpoint |
|-----------|--------|----------|
| CPI Inflation | FRED (Federal Reserve) | api.stlouisfed.org |
| GDP | FRED | api.stlouisfed.org |
| Governance Scores | World Bank | api.worldbank.org |
| Stock Quotes | Yahoo Finance | query1.finance.yahoo.com |

## Response Format

All data is returned as formatted tables with:
- Latest values
- Historical trends
- Diversification advice
- Wealth protection recommendations

## Rate Limits

All sources are public APIs with generous limits:
- FRED: 120 requests/minute
- World Bank: No explicit limit
- Yahoo Finance: Standard web limits

## Wealth Protection Framework

DiversiFi interprets economic data through a protection lens:

| Data | DiversiFi Interpretation |
|------|---------------------------|
| CPI > 3% | Inflation risk elevated → consider TIPS, gold, real assets |
| Governance declining | Country risk rising → diversify geographically |
| Stock volatility | Allocation risk → rebalance to stablecoins |
| GDP growth slowing | Economic risk → defensive positioning |
