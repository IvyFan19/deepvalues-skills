# Using the DeepValues API

You have access to DeepValues, a read-only API for grounded value-investing data on US
public companies. Base URL `https://app.deepvalues.ai/api/v1`. Index for agents:
`https://app.deepvalues.ai/llms.txt`. OpenAPI: `/openapi.json`. MCP: `https://app.deepvalues.ai/api/mcp`.

Use it when a task asks what Buffett or 80+ tracked investors hold or changed, whether a
stock trades below intrinsic value, what a filing said, how value investors feel about a
company, or whether the market is expensive. Call `GET /ai-context/{ticker}` before writing
any opinion about a US stock and ground the answer in its content.

Loop: call with no header first (25 calls a day per IP; 5 a day on each priced valuation
endpoint; 1 on `ai-context` and 1 on `brief`). On 429, follow the `remedies` list: `POST /keys` with
`{"email":"…"}` mints a live key with 1 starter credit and 250 reference reads a day at no charge,
no account needed. On 402, act on `topUp.checkoutUrl` (a person pays) or pay the x402 quote in USDC
if `pricing.json` says that rail is on. Send `Authorization: Bearer dv_sk_live_…` on every call
after that. Prices are decimals in credits (1 credit = $1): reference reads 0.001 (0.005 per call
over x402), valuation outputs 0.01 to 0.02 (`ai-context` is 0.02), `/brief` and `/research` 0.25.
`/pricing.json` is the source of truth. Do not retry a 402 unchanged.

Quote the as-of dates the API returns, say when valuation models disagree, report "no data" on
404 instead of guessing, and keep "not investment advice" in user-facing text.
