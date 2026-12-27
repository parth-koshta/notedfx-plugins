---
name: getting-started
description: Connect a trading account to NotedFx (MetaTrader 5, MetaTrader 4, cTrader, Match-Trader or TradeLocker) and check that its trades are syncing. Use when the user first installs NotedFx, asks how to set it up or connect MT5, MT4, cTrader, Match-Trader or TradeLocker, asks why trades aren't showing, or when another NotedFx request finds no accounts or trades.
---

# Getting started with NotedFx

NotedFx is a trading journal that fills itself in from the user's MetaTrader 5 (MT5), MetaTrader 4 (MT4), cTrader,
Match-Trader or TradeLocker account. It only reads the account. This plugin then reads and writes the journal through the `notedfx` MCP server.

## Steps

1. Call `check_connector`. It says where the user is, whichever way they connect.
   - If the tools aren't available or return an auth error, the user hasn't signed in yet. Tell them to connect
     NotedFx in their AI app (they'll be sent to NotedFx to sign in or create a free account), then try again.
2. If no account is connected yet:
   - Say what they'd get in a sentence or two (`what_they_get`), and why their last try failed if `summary` says so.
   - Ask whether they trade on MT5, MT4, cTrader, Match-Trader or TradeLocker, unless they've said. Pass their answer to
     `check_connector` as `platform`.
   - Give them the first entry in `ways` that fits, with the link it returns. The list has the easiest way first. Don't
     read out every way: offer another only if that one doesn't suit them.
   - On Match-Trader the way is a read-only API token. They create it in Match-Trader's API Access view and paste it
     on the NotedFx page the link opens, never in this chat.
   - On TradeLocker, give them the way `check_connector` returns, in its wording. Whatever it asks them to enter,
     they enter on NotedFx's own page, never in this chat.
   - If they only want to look around, give them the sample journal in `just_looking`.
   - Take them through it one step at a time. When they say it's done, call `check_connector` again.
3. If they choose the MT5 connector, follow the setup steps `check_connector` returns, in its wording. If MT5's Experts
   tab shows a message, match it against `problems` and give that fix.
4. If an account is connected but something is wrong, tell them what `summary` says and the matching entry in
   `next_steps`. When NotedFx tries again by itself, say when, and don't ask them to do anything.
5. If accounts are syncing, say which ones (from `list_accounts`: name and type, with firm and phase for a prop account only)
   and when each last synced. If `kind_confirmed` is false, ask once whether it's their own money, a prop firm's or a
   demo, and save the answer as `kind` with `set_account_settings`. Then offer three things to try next, in the user's
   words:
   - "Review my trading week"
   - "How much can I still lose today?" (if it has limits: a prop account's, or their own), else "What's costing me the
     most money?"
   - "Journal my trading day"

## Rules

- Only say what the tools return. Never guess balances, trade counts, sync times or links.
- NotedFx and this plugin can't trade. Don't offer to place or manage trades.
- Never ask for a password, connector key or token in the chat. The user types those only on NotedFx's own page or in
  MT5. If they paste one here anyway, don't use or repeat it: tell them to end it (a Match-Trader token in its API
  Access view) and make a new one.
