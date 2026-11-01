---
name: deepvalues-api
description: Use the DeepValues API when a task needs grounded value-investing data on a US public company — what Buffett, Li Lu, Pabrai and 80+ tracked investors hold or changed (13F), intrinsic value (DCF, owner earnings, Damodaran), fundamentals, SEC filings, value-investor sentiment, the Buffett Indicator and Shiller PE, or a paste-ready grounding context block. Keyless trial with no account; pay per call in credits.
---

# DeepValues API

Base URL `https://app.deepvalues.ai/api/v1`. JSON in, JSON out. Errors are RFC 7807
`application/problem+json`. Full index: `https://app.deepvalues.ai/llms.txt`.
OpenAPI 3.1: `https://app.deepvalues.ai/api/v1/openapi.json`.

## When to reach for it

- "Who owns X?", "what did guru Y buy or sell?", "is X below intrinsic value?",
  "what did the latest 10-K say?", "how do value investors feel about X?",
  "is the market expensive?" (Buffett Indicator, Shiller PE).
- Before writing an opinion about a US stock: call `ai-context/{ticker}` once and
  ground the answer in it. It joins overview, fundamentals, 13F moves, filings,
  sentiment and the DeepValues stance into one system-prompt-sized block.

Do not use it for intraday prices, options, crypto, or non-US listings.

## The loop: try, key, pay, call

1. **Try with no header.** 19 read endpoints answer keyless: 25 calls a day per IP,
   5 a day on each $0.005 endpoint, 1 a day on `ai-context`. Watch `X-RateLimit-Remaining`.
   ```bash
   curl -s "https://app.deepvalues.ai/api/v1/fundamentals/AAPL"
   ```
2. **Mint a key when the allowance runs out** (a 429 tells you so and lists `remedies`).
   No account, no browser:
   ```bash
   curl -s -X POST https://app.deepvalues.ai/api/v1/keys \
     -H 'Content-Type: application/json' -d '{"email":"you@example.com"}'
   ```
   `{}` returns a sandbox key (real data, never billed, small quota, no `/research`).
   An email returns a live key with 1 starter credit. The key is shown once. Keep it;
   the email is a label, not a login.
3. **Pay.** A 402 means the balance cannot cover the price. The body carries `topUp`
   with a ready `checkoutUrl` (Stripe, a person pays) and, when enabled, an x402 quote
   you can pay in USDC yourself by resending the request with a signed payment. Check
   `https://app.deepvalues.ai/api/v1/pricing.json` for which rails are on.
4. **Call** with `Authorization: Bearer dv_sk_live_…`. Each 2xx debits the price.
   1 credit = $1; most reads are 0.001 or 0.005 credits; `/research` is 3.

Read `X-RateLimit-*` and `price_credits` as decimals. Never retry a 402 unchanged.

## Endpoint map

| Need | Call | Price |
|---|---|---|
| Everything about one company, for grounding | `GET /ai-context/{ticker}?token_budget=` | 0.005 |
| Intrinsic value, three models | `GET /intrinsic-value/{ticker}` | 0.005 |
| Who holds it, by guru | `GET /smart-money/holdings?ticker=` | 0.005 |
| Recent material moves, newest filing first | `GET /gurus/moves?filed_since=&slugs=&limit=` | 0.005 |
| Moves in a window, filtered | `GET /smart-money/changes?since=&status=new\|added\|trimmed\|exited` | 0.005 |
| One move explained | `GET /verdict/{ticker}?guru=` and `GET /mirror-brief/{ticker}?guru=` | 0.005 |
| The roster, one guru, a full portfolio | `GET /gurus`, `GET /gurus/{slug}`, `GET /gurus/{slug}/portfolio?as_of=` | 0.005 |
| Human theses | `GET /theses?ticker=&sentiment=&min_conviction=` | 0.005 |
| Statements | `GET /fundamentals/{ticker}?period=annual\|quarterly&limit=` | 0.001 |
| Overview, search | `GET /companies/{ticker}/overview`, `GET /companies?q=` | 0.001 |
| Filings | `GET /filings/{ticker}?form=10-K&limit=` | 0.001 |
| News and sentiment | `GET /news/{ticker}`, `GET /sentiment/{ticker}?window=7d` | 0.001 |
| Market level | `GET /indicators/buffett`, `GET /indicators/shiller-pe` | 0.001 |
| A full multi-analyst briefing (slow, keyed only) | `GET /research/{ticker}?language=English` | 3 |

Guru slugs look like `warren-buffett`, `li-lu`, `mohnish-pabrai`; `GET /gurus` lists them.
Details in `references/endpoints.md`.

## Answering well

- Quote the filing quarter and the as-of date the API returns. 13F data lags a quarter.
- State the margin of safety as the API's gap between price and fair value; say when
  the models disagree.
- Say "the API has no data for X" rather than guessing when a call returns 404.
- Nothing from this API is investment advice; keep that line in user-facing output.

## Errors

| Status | Meaning | Do |
|---|---|---|
| 401 `missing-key` | keyed endpoint, no key | mint one (step 2) |
| 402 | balance short | act on `topUp` or the x402 quote; do not retry unchanged |
| 404 | unknown ticker or guru | search with `/companies?q=` or `/gurus` |
| 429 `anonymous-quota-exceeded` | keyless allowance spent | follow `remedies`, or wait for `X-RateLimit-Reset` |
| 429 (keyed) | daily bucket spent | wait for 00:00 UTC |
