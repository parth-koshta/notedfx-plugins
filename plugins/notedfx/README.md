# NotedFx for Claude and Codex

[NotedFx](https://notedfx.com) is a trading journal that fills itself in from MetaTrader 5. This plugin connects your
journal to your AI app, so you can ask about your own trading in plain words and write your journal without leaving
the chat.

It adds the NotedFx MCP server (`https://notedfx.com/api/mcp`, sign-in with your NotedFx account) and six skills:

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

## Setup

1. Create a free account at [notedfx.com](https://notedfx.com) and connect MT5 at
   [notedfx.com/connect](https://notedfx.com/connect).
2. Install the plugin. In Claude Code:

   ```
   /plugin install notedfx --marketplace parth-koshta/notedfx-plugins
   ```

   In Codex: `codex plugin marketplace add parth-koshta/notedfx-plugins`, then install NotedFx from the Plugins
   directory. The first time a NotedFx tool runs, your AI app sends you to notedfx.com to sign in and
   choose what it may do (read, read and write, or read, write and delete).

## Privacy

Your journal stays in NotedFx. The plugin sends your AI app only what a tool returns for your request. See the
[privacy policy](https://notedfx.com/privacy) and [terms](https://notedfx.com/terms). Support: support@notedfx.com.
