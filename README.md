# DeepValues skills for coding agents

Skill files that teach Claude Code, Codex, Cursor and any other agent how to use the
[DeepValues API](https://app.deepvalues.ai/developers): what Buffett and 80+ tracked
investors hold, intrinsic values, SEC filings, sentiment, and a drop-in grounding
context for US public companies. Keyless trial, no account, pay per call.

## Install

**Claude Code**

```bash
git clone https://github.com/IvyFan19/deepvalues-skills
cp -r deepvalues-skills/skills/deepvalues-api ~/.claude/skills/
```

Then ask: *"What does Berkshire hold in Apple and is it below intrinsic value?"*

**Codex / Cursor / anything that reads AGENTS.md**

Copy `AGENTS.md` into your project, or paste its contents into your agent's system prompt.

**Hosted MCP (no install)**

```json
{ "mcpServers": { "deepvalues": { "type": "http", "url": "https://app.deepvalues.ai/api/mcp" } } }
```

Add `"headers": { "Authorization": "Bearer dv_sk_live_…" }` once you have a key.

## What is in here

| Path | For |
|---|---|
| `skills/deepvalues-api/SKILL.md` | The skill: when to use the API, the four-step loop (try, key, pay, call), the endpoint map |
| `skills/deepvalues-api/references/endpoints.md` | Every endpoint with parameters and price |
| `AGENTS.md` | The same guidance in the AGENTS.md convention |
| `examples/curl.sh` | The whole loop in six curl commands |

## Related

- Python client: https://github.com/IvyFan19/deepvalues-python
- Local MCP server: https://github.com/IvyFan19/deepvalues-mcp
- Agent evals: https://github.com/IvyFan19/deepvalues-evals
- Machine-readable index: https://app.deepvalues.ai/llms.txt
- Open research corpus (CC BY 4.0): https://research.deepvalues.ai/for-agents/

MIT. Data is for research; nothing here is investment advice.
