#!/usr/bin/env bash
# The whole DeepValues loop in six commands. Needs curl and jq.
set -euo pipefail
B=https://app.deepvalues.ai/api/v1

echo "1. keyless: who holds AAPL"
curl -s "$B/smart-money/holdings?ticker=AAPL" | jq '.holders[:3] // .'

echo "2. keyless: intrinsic value"
curl -s -D - "$B/intrinsic-value/AAPL" -o /tmp/dv-iv.json | grep -i x-ratelimit
jq '{ticker, fair_value: .fair_value // .models}' /tmp/dv-iv.json

echo "3. mint a sandbox key (never billed)"
KEY=$(curl -s -X POST "$B/keys" -H 'Content-Type: application/json' -d '{}' | jq -r .key)
echo "   $KEY"

echo "4. the key's balance and quota"
curl -s "$B/keys/me" -H "Authorization: Bearer $KEY" | jq .

echo "5. a keyed call"
curl -s "$B/gurus/moves?limit=3" -H "Authorization: Bearer $KEY" | jq '.moves[:3] // .'

echo "6. prices and rails"
curl -s "$B/pricing.json" | jq '{usd_per_credit, x402: .payment.x402.enabled, charged: .charged[:3]}'
