---
name: getting-started
description: Connect NotedFx and check that the user's MT5 trades are syncing. Use when the user first installs NotedFx, asks how to set it up or connect MT5, or when another NotedFx request finds no accounts or trades.
---

# Getting started with NotedFx

NotedFx is a trading journal that fills itself in from MetaTrader 5 (MT5). A small read-only connector in MT5 sends
the account's closed deals to NotedFx; this plugin then reads and writes the journal through the `notedfx` MCP server.

## Steps

1. Call `get_profile` and `get_sync_status`.
   - If the tools aren't available or return an auth error, the user hasn't signed in yet. Tell them to connect the
     NotedFx app/connector in their AI app (they'll be sent to notedfx.com to sign in or create a free account), then
     try again.
2. If `get_sync_status` shows no accounts or no deals, MT5 isn't connected yet. Send them to
   **https://notedfx.com/connect**, which walks through it in a couple of minutes: download the connector, add
   `https://notedfx.com` to MT5's allowed WebRequest URLs, add the connector as a Service and paste their connector
   key. Mention that the connector only reads history: it can't place, change or close a trade.
3. If accounts are syncing, say which ones (from `list_accounts`: name, firm, phase), when each last synced, and how
   many trades NotedFx holds. If an account hasn't synced for more than a day while the user is trading it, suggest
   they open MT5 and check the connector service is running.
4. Offer three things to try next, in the user's words:
   - "Review my trading week"
   - "How much room is left on my prop account today?"
   - "What's costing me the most money?"

## Rules

- Only say what the tools return. Never guess balances, trade counts or sync times.
- NotedFx and this plugin can't trade. Don't offer to place or manage trades.
- Never ask the user to paste a connector key or token into the chat.
