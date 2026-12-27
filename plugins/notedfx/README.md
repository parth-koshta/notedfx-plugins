# NotedFx for Claude

Let Claude keep your trading journal for you. NotedFx brings in your MetaTrader 5, MetaTrader 4, cTrader, Match-Trader or TradeLocker trades by
itself. Tell Claude how the day went, and it fills in the day's journal, trade notes and ratings beside your real
trades. You can also ask about your own trading in plain words.

It adds the NotedFx MCP server (you sign in with your NotedFx account the first time a tool runs) and six skills:

| Skill | Ask something like |
|---|---|
| `getting-started` | "Set up NotedFx" / "Is my MT5 syncing?" |
| `weekly-review` | "Review my trading week" |
| `limits-check` | "How much can I still lose today?" |
| `journal-today` | "Journal today" |
| `trade-debrief` | "Debrief my last gold trade" |
| `find-leaks` | "What's costing me the most money?" |

## What it can and can't do

- It reads your NotedFx journal: accounts, trades, reports, insights, limits (a prop firm's or your own), journal days, notes and replay.
- With write access it can save what you ask it to: day notes, trade notes and ratings, notebook notes, checklist
  ticks, tag rules and account settings. Deleting anything needs delete access, which you choose when you sign in.
- It can't place, change or close a trade. NotedFx's MT5 connector only reads your history.
- It reports your own numbers. It doesn't give trading or financial advice.

## Privacy

Your journal stays in NotedFx. The plugin sends Claude only what a tool returns for your request. The privacy policy,
terms and support contact are linked from this plugin's listing.
