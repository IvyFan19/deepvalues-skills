# DeepValues API endpoints

Generated from https://app.deepvalues.ai/api/v1/openapi.json on 2026-11-01. Base URL `https://app.deepvalues.ai/api/v1`. Prices in credits (1 credit = $1); 0 means free. Keyless means the endpoint answers with no Authorization header inside the daily allowance.

## `POST /keys`

Mint an API key — no account, session or browser needed

- Price: 0 credits

- Body:
  - `email`: string — Contact address for a live key. Omit for a sandbox key.
  - `label`: string

## `GET /keys/me`

This key: exact credit balance, remaining quota, environment

- Price: 0 credits


## `DELETE /keys/me`

Revoke this key

- Price: 0 credits


## `GET /credits/checkout`

Credit packs on sale

- Price: 0 credits


## `POST /credits/checkout`

Get a Stripe Checkout URL that tops up this key’s balance

- Price: 0 credits

- Body:
  - `pack` (required): string one of 1000, 5000, 20000

## `POST /credits/top-up`

Buy credits in USDC over x402 — no card, no human

- Price: 0 credits

- Parameters:
  - `credits` (query, required, integer): Whole credits to buy (1 credit = 1 USDC).

## `GET /pricing`

Machine-readable price list and the ways to pay

- Price: 0 credits


## `GET /account`

Account info + current quota usage

- Price: 0 credits


## `GET /smart-money/holdings`

Which curated gurus hold this ticker

- Price: 0.005 credits · keyless trial

- Parameters:
  - `ticker` (query, required, string)
  - `quarter_end` (query, string): ISO date; default = latest available

## `GET /smart-money/changes`

Material guru moves in a time window

- Price: 0.005 credits · keyless trial

- Parameters:
  - `since` (query, required, string): ISO date OR YYYY-QN format. Filters on the QUARTER a position belongs to (quarter_end), not on when it was filed.
  - `filed_since` (query, string): Only rows that reached us on or after this date (each row carries filed_at). Use it to poll for genuinely new 13F filings; `since` alone cannot tell a filing from this week from one made months ago in the same quarter.
  - `min_position_usd` (query, number)
  - `status` (query, string one of new, added, trimmed, exited)

## `GET /gurus/moves`

Material guru moves, newest filing first, each with its verdict

- Price: 0.005 credits · keyless trial

- Parameters:
  - `filed_since` (query, string): Only moves filed on or after this date. Poll with it.
  - `slugs` (query, string): Comma-separated guru slugs; default is every guru.
  - `limit` (query, integer)

## `GET /verdict/{ticker}`

The verdict line for one filed move

- Price: 0.005 credits · keyless trial

- Parameters:
  - `ticker` (path, required, string)
  - `guru` (query, required, string)
  - `quarter` (query, string): Quarter end; default = the most recent quarter we hold.

## `GET /mirror-brief/{ticker}`

An impersonal brief on one filed move, for an agent to act on

- Price: 0.005 credits · keyless trial

- Parameters:
  - `ticker` (path, required, string)
  - `guru` (query, required, string)
  - `quarter` (query, string)

## `GET /gurus`

Curated guru roster

- Price: 0.005 credits · keyless trial

- Parameters:
  - `style` (query, string one of value, growth, activist, macro, quant)
  - `limit` (query, integer)

## `GET /gurus/{slug}`

One guru: bio + top holdings

- Price: 0.005 credits · keyless trial

- Parameters:
  - `slug` (path, required, string)

## `GET /gurus/{slug}/portfolio`

One guru's full portfolio at a quarter

- Price: 0.005 credits · keyless trial

- Parameters:
  - `slug` (path, required, string)
  - `as_of` (query, string)

## `GET /theses`

Structured human investment theses

- Price: 0.005 credits · keyless trial

- Parameters:
  - `ticker` (query, string)
  - `min_conviction` (query, integer)
  - `sentiment` (query, string one of bullish, bearish, neutral)
  - `limit` (query, integer)

## `GET /intrinsic-value/{ticker}`

DCF + Owner Earnings + Damodaran intrinsic value

- Price: 0.005 credits · keyless trial

- Parameters:
  - `ticker` (path, required, string)

## `GET /indicators/buffett`

Buffett Indicator with zone classification

- Price: 0.001 credits · keyless trial

- Parameters:
  - `history_years` (query, integer)

## `GET /indicators/shiller-pe`

Shiller PE with historical percentile

- Price: 0.001 credits · keyless trial

- Parameters:
  - `history_years` (query, integer)

## `GET /companies`

Company search

- Price: 0.001 credits · keyless trial

- Parameters:
  - `q` (query, string)
  - `limit` (query, integer)

## `GET /companies/{ticker}/overview`

Company overview

- Price: 0.001 credits · keyless trial

- Parameters:
  - `ticker` (path, required, string)

## `GET /fundamentals/{ticker}`

Income + balance + cashflow

- Price: 0.001 credits · keyless trial

- Parameters:
  - `ticker` (path, required, string)
  - `period` (query, string one of annual, quarterly)
  - `limit` (query, integer)

## `GET /filings/{ticker}`

SEC filings (10-K, 10-Q, 8-K, etc)

- Price: 0.001 credits · keyless trial

- Parameters:
  - `ticker` (path, required, string)
  - `form` (query, string)
  - `limit` (query, integer)

## `GET /news/{ticker}`

Sentiment-scored news

- Price: 0.001 credits · keyless trial

- Parameters:
  - `ticker` (path, required, string)
  - `since` (query, string)
  - `sentiment` (query, string one of bullish, bearish, neutral)

## `GET /sentiment/{ticker}`

Value-investor sentiment rollup (not WSB noise)

- Price: 0.001 credits · keyless trial

- Parameters:
  - `ticker` (path, required, string)
  - `source` (query, string one of reddit, stocktwits, combined)
  - `window` (query, string one of 24h, 7d, 30d)

## `GET /research/{ticker}`

AI multi-analyst research briefing (HEADLINE)

- Price: 3 credits

- Parameters:
  - `ticker` (path, required, string)
  - `language` (query, string one of English, Chinese)

## `GET /ai-context/{ticker}`

Drop-in AI grounding context (DIFFERENTIATED)

- Price: 0.005 credits · keyless trial

- Parameters:
  - `ticker` (path, required, string)
  - `token_budget` (query, integer)

## `GET /webhooks`

List webhook subscriptions

- Price: 0 credits


## `POST /webhooks`

Create webhook subscription

- Price: 0 credits

- Body:
  - `url` (required): string
  - `events` (required): array
  - `label`: string

## `DELETE /webhooks/{id}`

Delete a webhook subscription

- Price: 0 credits

- Parameters:
  - `id` (path, required, string)

## `POST /webhooks/{id}/test`

Send a test delivery to a webhook subscription

- Price: 0 credits

- Parameters:
  - `id` (path, required, string)
