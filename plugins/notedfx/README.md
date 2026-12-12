# NotedFx for Claude

NotedFx is a trading journal that fills itself in from MetaTrader 5. This plugin connects your journal to Claude, so
you can ask about your own trading in plain words and write your journal without leaving the chat.

It adds the NotedFx MCP server (you sign in with your NotedFx account the first time a tool runs) and six skills:

| Skill | Ask something like |
|---|---|
| `getting-started` | "Set up NotedFx" / "Is my MT5 syncing?" |
| `weekly-review` | "Review my trading week" |
| `prop-firm-check` | "How much room is left on my prop account today?" |
| `journal-today` | "Journal today" |
| `trade-debrief` | "Debrief my last gold trade" |
| `find-leaks` | "What's costing me the most money?" |

## What it can and can't do

- It reads your NotedFx journal: accounts, trades, reports, insights, prop-firm limits, journal days, notes and replay.
- With write access it can save what you ask it to: day notes, trade notes and ratings, notebook notes, checklist
  ticks, tag rules and account settings. Deleting anything needs delete access, which you choose when you sign in.
- It can't place, change or close a trade. NotedFx's MT5 connector only reads your history.
- It reports your own numbers. It doesn't give trading or financial advice.

## Privacy

Your journal stays in NotedFx. The plugin sends Claude only what a tool returns for your request. The privacy policy,
terms and support contact are linked from this plugin's listing.
