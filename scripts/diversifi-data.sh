#!/bin/bash
# DiversiFi Data Fetcher - Economic Data for Portfolio Protection

CACHE_DIR="/tmp/diversifi-cache"
mkdir -p "$CACHE_DIR"

CYAN='\033[0;36m'
GREEN='\033[0;32m'
NC='\033[0m'
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36"

log_info() { echo -e "${CYAN}[INFO]${NC} $1"; }
log_ok() { echo -e "${GREEN}[OK]${NC} $1"; }

wb_curl() {
    curl -s "$1" > /tmp/wb.json
    python3 << 'PYEOF'
import json
try:
    d = json.load(open('/tmp/wb.json'))
    if len(d) > 1 and d[1] and 'value' in d[1][0]:
        v = d[1][0]['value']
        print(round(v, 2) if v else "N/A")
    else:
        print("N/A")
except:
    print("N/A")
PYEOF
}

cmd_inflation() {
    log_info "Fetching inflation..."
    local val=$(wb_curl "https://api.worldbank.org/v2/country/US/indicator/NY.GDP.DEFL.KD.ZG?format=json&date=2023&per_page=1")
    if [ "$val" != "N/A" ]; then
        echo "📊 US Inflation (World Bank GDP Deflator)"
        echo "| Metric | Value |"
        echo "|--------|-------|"
        echo "| Rate | $val% |"
        echo "| Year | 2023 |"
        [ "$(echo "$val > 3" | bc 2>/dev/null || echo 0)" -eq 1 ] && echo "| Status | ⚠️ Elevated |" || echo "| Status | ✅ Normal |"
        log_ok "Inflation: $val%"
    fi
}

cmd_stock() {
    local sym="${1:-AAPL}"
    log_info "Fetching $sym..."
    local data=$(curl -s -A "$UA" "https://query1.finance.yahoo.com/v8/finance/chart/$sym?range=1d&interval=1m" 2>/dev/null)
    if echo "$data" | grep -q "regularMarketPrice"; then
        local price=$(echo "$data" | grep -o '"regularMarketPrice":[0-9.]*' | head -1 | cut -d':' -f2)
        local change=$(echo "$data" | grep -o '"regularMarketChange":[0-9.-]*' | head -1 | cut -d':' -f2)
        echo "📈 $sym (Yahoo Finance)"
        echo "| Metric | Value |"
        echo "|--------|-------|"
        echo "| Price | \$$price |"
        [ -n "$change" ] && echo "| Change | \$$change |"
    else
        echo "❌ $sym unavailable"
    fi
}

cmd_governance() {
    local country="${1:-US}"
    log_info "Fetching governance for $country..."
    local val=$(wb_curl "https://api.worldbank.org/v2/country/$country/indicator/IC.LGL.GOQ.XD?format=json&date=2023&per_page=1")
    if [ "$val" != "N/A" ]; then
        echo "🌍 $country Governance (World Bank)"
        echo "| Metric | Value |"
        echo "|--------|-------|"
        echo "| Rule of Law | $val |"
        echo "| Year | 2023 |"
    fi
}

case "${1:-help}" in
    inflation|cpi) cmd_inflation ;;
    stock) cmd_stock "$2" ;;
    governance|wb) cmd_governance "$2" ;;
    portfolio)
        echo "🛡️ DiversiFi Portfolio Analysis"
        echo ""
        cmd_inflation
        echo ""
        cmd_stock SPY
        ;;
    help|--help|-h)
        cat <<'EOF'
DiversiFi Data Fetcher 📊

Usage: diversifi-data <cmd> [args]

Commands:
  inflation         - US inflation rate
  stock <symbol>    - Stock quote
  governance <code>  - Country governance
  portfolio         - Full analysis

Examples:
  diversifi-data inflation
  diversifi-data stock AAPL
  diversifi-data governance US
  diversifi-data portfolio

Sources: World Bank, Yahoo Finance (public APIs)
EOF
        ;;
esac
